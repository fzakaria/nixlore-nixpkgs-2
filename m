From: "fail600time" <fail600time@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gbinder-python is outdated
Date: Sat, 12 Nov 2022 12:21:25 +0000
Message-ID: <200843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200843
X-GitHub-Login: fail600time
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 waydroid is now updated to use android 11 images by default, however it causing some issues due to python-gbinder need version 1.1.0 and above
```
[18:43:08] Starting waydroid session
[18:43:10] Failed to add service waydroidusermonitor: -2147483647
[18:43:10] Failed to add service waydroidclipboard: -2147483647
```
###### Checklist

- [x] Checked the [nixpkgs master branch](https://github.com/NixOS/nixpkgs)

- [x] Checked the [nixpkgs pull requests](https://github.com/NixOS/nixpkgs/pulls)

###### Project name
`nix search` name: `python3Packages.gbinder-python`

current version: 1.0.0
desired version: 1.1.1

###### Notify maintainers

maintainers: @CajuM

###### Note for maintainers

Please tag this issue in your PR.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/200843
