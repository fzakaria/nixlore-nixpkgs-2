From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maintainers: Fix github account names
Date: Mon, 18 Sep 2023 00:31:46 +0000
Message-ID: <255785.c1722618205@nixpkgs.nixlore.dev>
In-Reply-To: <255785@nixpkgs.nixlore.dev>
References: <255785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255785#issuecomment-1722618205
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> None of the deleted maintainers hold any package maintainership.

That doesn't seem to match my greps:

```
pkgs/development/tools/extism-cli/default.nix:    maintainers = with maintainers; [ borlaag ];
pkgs/development/libraries/yas/default.nix:    maintainers = with maintainers; [ ee2500 ];
pkgs/tools/virtualization/uefi-run/default.nix:    maintainers = [ maintainers.maddiethecafebabe ];
pkgs/applications/virtualization/rvvm/default.nix:    maintainers = with maintainers; [ nebulka ];
```
