From: "lockejan" <lockejan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: OpenSSH: reenable kerberos under darwin by default?
Date: Mon, 16 May 2022 15:54:44 +0000
Message-ID: <173280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173280
X-GitHub-Login: lockejan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is more of a feature request.

Skimming through git history I see that kerberos has been disabled for darwin: https://github.com/NixOS/nixpkgs/commit/4e09c26ea1e6c69f528efafee59bd11ab02153b1

Additionally Homebrew ships the same OpenSSH version, including some apple patches that I don't see in the current nix expression for openssh, plus it includes kerberos support.
https://github.com/Homebrew/homebrew-core/blob/HEAD/Formula/openssh.rb

I wonder why kerberos has has been disabled by default for darwin.

I currently use overrides for openSSH, but I'd rather want to know if the initial reasons for disabling it are still valid.
I guess not, but please clarify if otherwise.

### Notify maintainers
 @dasJ @thefloweringash

---
GitHub: https://github.com/NixOS/nixpkgs/issues/173280
