From: "chpio" <chpio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: thunderbird@78: enable smartcard gpg support
Date: Fri, 25 Sep 2020 15:26:46 +0000
Message-ID: <98765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98765
X-GitHub-Login: chpio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The "new" thunderbird@78 has native support for gpg now. 

**To Reproduce**
Steps to reproduce the behavior:
1. install thunderbird@78
2. [configure the gpg key manually](https://wiki.mozilla.org/Thunderbird:OpenPGP:Smartcards#Configure_an_email_account_to_use_an_external_GnuPG_key)
3. the mail encryption doesn't work

**Expected behavior**
It should support gpg smartcards or at least have an option to install [all needed dependencies](https://wiki.mozilla.org/Thunderbird:OpenPGP:Smartcards#Install_GnuPG_and_GPGME) (*gpgme*).

**Notify maintainers**
@eelco
@lovesegfault
@pierron
@vcunat

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.10, NixOS, 21.03pre244045.1179840f9a8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"nixos-21.03pre244045.1179840f9a8"`
 - channels(thomas): `"nixpkgs-21.03pre243895.72b9660dc18"`
 - nixpkgs: `/home/thomas/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/98765
