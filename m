From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gb-backup: 2021-03-06 -> 2021-04-07
Date: Mon, 10 May 2021 17:23:31 +0000
Message-ID: <122292.rc629538990@nixpkgs.nixlore.dev>
In-Reply-To: <122292.patch.7c609936c5b0@nixpkgs.nixlore.dev>
References: <122292@nixpkgs.nixlore.dev> <122292.patch.7c609936c5b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122292#discussion_r629538990
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/gamerbackup/default.nix b/pkgs/tools/backup/gamerbackup/default.nix
> @@ -1,24 +1,28 @@
> [...]
> +    rev = "904813bf0bbce048af5795618d58c0b1953f9ff8";
> +    sha256 = "111jrcv4x38sc19xha5q3pd2297s13qh1maa7sa1k09hgypvgsxf";
>    };
>  
>    vendorSha256 = "0m2aa6p04b4fs7zncar1mlykc94pp527phv71cdsbx58jgsm1jnx";
>  
> -  buildInputs = [ lepton ];
> +  nativeBuildInputs = [ makeWrapper lepton ];

```suggestion
  nativeBuildInputs = [ makeWrapper ];
```
