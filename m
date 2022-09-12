From: "0xr0bert" <0xr0bert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: evolution-ews: Adding accounts doesn't work
Date: Mon, 12 Sep 2022 07:24:13 +0000
Message-ID: <190887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190887
X-GitHub-Login: 0xr0bert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Can't add accounts with evolution-ews

### Steps To Reproduce
1. Install evolution with ews like so:
```
progams.evolution = {
  enable = true;
  plugins = [ pkgs.evolution-ews ];
}
```
2. Try to add an office 365 account (anything doesn't really matter) using the https://outlook.office365.com/EWS/Exchange.asmx url.
3. Set authentication to OAuth2 (haven't tried any others).
4. Save account

### Expected behavior
It should ask you to log in. It doesn't. It also doesn't  show the account at all, almost like it doesn't save.

Works ok on flatpak version, so probably not a bug upstream.

### Notify maintainers
@dasj19

---
GitHub: https://github.com/NixOS/nixpkgs/issues/190887
