From: "bbenne10" <bbenne10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Update_request:_VaultWarden_1.26.0_=E2=86=92_1.27.0_(in_22.11_c?= =?utf-8?q?hannel)?=
Date: Mon, 27 Feb 2023 15:05:30 +0000
Message-ID: <218628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/218628
X-GitHub-Login: bbenne10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Package name: VaultWarden
- Latest released version: 1.27.0
- Current version on the unstable channel: 1.27.0
- Current version on the stable/release channel: 1.26.0
- [X] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

The currently packaged version of VaultWarden in 22.11 is out of date enough as to be incompatible with officially released BitWarden clients. As I understand it, the latest release has no drawbacks and is *server* backwards compatible but *is* compatible with the latest clients. Given that the expectation of the stable channel is to be inter-compatible with the world generally, I would expect the most currently compatible server to be present there. That is not the case presently. I think we should simply backport 1.27.0 from unstable to 22.11. 

**Notify maintainers**
@msteen 
@ivan 

-----

Note for maintainers: Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/218628
