From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] EasyOCR: init at 1.6.2
Date: Thu, 17 Nov 2022 21:03:43 +0000
Message-ID: <196693.rc1025727985@nixpkgs.nixlore.dev>
In-Reply-To: <196693.patch.314ba1217536@nixpkgs.nixlore.dev>
References: <196693@nixpkgs.nixlore.dev> <196693.patch.314ba1217536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196693#discussion_r1025727985
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2937,6 +2937,8 @@ in {
>  
>    easygui = callPackage ../development/python-modules/easygui { };
>  
> +  EasyOCR = callPackage ../development/python-modules/EasyOCR { };

```suggestion
  easyocr = callPackage ../development/python-modules/easyocr { };
```
python attrs must be normalized
