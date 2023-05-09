From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.pydicom-seg: init at 0.4.1
Date: Tue, 09 May 2023 21:44:10 +0000
Message-ID: <230962.rc1189161840@nixpkgs.nixlore.dev>
In-Reply-To: <230962.patch.1b4e5452527a@nixpkgs.nixlore.dev>
References: <230962@nixpkgs.nixlore.dev> <230962.patch.1b4e5452527a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230962#discussion_r1189161840
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pydicom-seg/default.nix b/pkgs/development/python-modules/pydicom-seg/default.nix
> @@ -0,0 +1,58 @@
> [...]
> +  ];
> +
> +  pythonImportsCheck = [
> +    "pydicom_seg"
> +  ];
> +
> +  meta = with lib; {
> +    description = "Medical segmentation file reading and writing";

```suggestion
    changelog = "https://github.com/razorx89/pydicom-seg/releases/tag/v${version}";
    description = "Medical segmentation file reading and writing";
```
