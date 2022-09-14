From: "zarelit" <zarelit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Openproject
Date: Wed, 14 Sep 2022 07:58:19 +0000
Message-ID: <191159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191159
X-GitHub-Login: zarelit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**

Web based open source project management software. It is based on rails (like Redmine or Gitlab) but has some moving parts e.g. cache, database, etc

**Metadata**

* homepage URL: https://www.openproject.org/
* source URL: https://github.com/opf/openproject
* license: GNU General Public License version 3
* platforms: linux, darwin

**Existing work**

Package/service originally requested in #164019  , but a separate issue is needed due to the size of the application.

The Gemfile of the application use features not yet handled by bundix (see: nix-community/bundix#84)

The project seems to have some nix related files in their sources: https://github.com/opf/openproject/tree/dev/nix

---
GitHub: https://github.com/NixOS/nixpkgs/issues/191159
