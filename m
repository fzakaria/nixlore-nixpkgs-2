From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qutebrowser crashes on unstable
Date: Thu, 08 Apr 2021 14:28:49 +0000
Message-ID: <118784.c815870787@nixpkgs.nixlore.dev>
In-Reply-To: <118784@nixpkgs.nixlore.dev>
References: <118784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118784#issuecomment-815870787
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda 
Here is what I have in `/etc/os-release` (that's what caused qutebrowser to crash, according to the fix in the linked issue):
```
NAME=NixOS
ID=nixos
VERSION="20.09.20210402.46ba1c3 (Nightingale)"
VERSION_CODENAME=nightingale
VERSION_ID="20.09.20210402.46ba1c3"
PRETTY_NAME="NixOS 20.09 (Nightingale)"
LOGO="nix-snowflake"
HOME_URL="https://nixos.org/"
DOCUMENTATION_URL="https://nixos.org/learn.html"
SUPPORT_URL="https://nixos.org/community.html"
BUG_REPORT_URL="https://github.com/NixOS/nixpkgs/issues"
```
Specifically, `VERSION_ID` and `VERSION` fields. If yours look different, it may not fail.
