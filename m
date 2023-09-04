From: "me00001" <me00001@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Package request: Bubblejail
Date: Mon, 04 Sep 2023 12:25:09 +0000
Message-ID: <253256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253256
X-GitHub-Login: me00001
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
Bubblejail's design is based on observations of Firejail's faults.

One of the biggest issues with Firejail is that you can accidentally run unsandboxed applications and not notice.

Bubblejail, instead of trying to transparently overlay an existing home directory, creates a separate home directory.

Every Instance represents a separate home directory. Typically, every sandboxed application has its own home directory.

Each instance has a services.toml file which defines the configuration of the instance such as system resources that the sandbox should have access to.

Service represents some system resources that the sandbox can be given access to. For example, the Pulse Audio service gives access to the Pulse Audio socket so that the application can use sound.

Profile is a predefined set of services that a particular application uses. Using profiles is entirely optional.

**Metadata**

* homepage URL: https://github.com/igo95862/bubblejail
* source URL: https://github.com/igo95862/bubblejail
* license:  GPL-3.0
* platforms: linux

---
GitHub: https://github.com/NixOS/nixpkgs/issues/253256
