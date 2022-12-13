From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] plasma-vault: add gocryptfs support
Date: Tue, 13 Dec 2022 16:29:26 +0000
Message-ID: <205519.rc1047405976@nixpkgs.nixlore.dev>
In-Reply-To: <205519.patch.898474c22f59@nixpkgs.nixlore.dev>
References: <205519@nixpkgs.nixlore.dev> <205519.patch.898474c22f59@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205519#discussion_r1047405976
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/plasma-5/plasma-vault/default.nix b/pkgs/desktops/plasma-5/plasma-vault/default.nix
> @@ -36,6 +37,8 @@ mkDerivation {
>      ''-DNIXPKGS_CRYFS=\"${lib.getBin cryfs}/bin/cryfs\"''
>  
>      ''-DNIXPKGS_FUSERMOUNT=\"${lib.getBin fuse}/bin/fusermount\"''
> +

```suggestion
    ''-DNIXPKGS_CRYFS=\"${lib.getBin cryfs}/bin/cryfs\"''
    ''-DNIXPKGS_FUSERMOUNT=\"${lib.getBin fuse}/bin/fusermount\"''
```
also drop the new line in line 36
