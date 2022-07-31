From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: spot: doesn't remember user credentials
Date: Sun, 31 Jul 2022 10:30:08 +0000
Message-ID: <184195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/184195
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`pkgs.spot` fails to remember user credentials.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Use Phosh.
1. Open `spot`
1. Log in with spotify credentials
1. Close `spot`.
1. Open `spot`

### Actual behaviour

`spot` does not auto-login, and instead prompts for credentials.

### Expected behavior

`spot` auto-logins in, since it should remember credentials.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/184195
