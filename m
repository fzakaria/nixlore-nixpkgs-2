From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [DRAFT] pix: init at 2.1.1
Date: Mon, 09 May 2022 16:37:28 +0000
Message-ID: <154750.rc868206760@nixpkgs.nixlore.dev>
In-Reply-To: <154750.patch.75d6116cc9bf@nixpkgs.nixlore.dev>
References: <154750@nixpkgs.nixlore.dev> <154750.patch.75d6116cc9bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154750#discussion_r868206760
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mauikit-imagetools/default.nix b/pkgs/development/libraries/mauikit-imagetools/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    kquickimageedit
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://invent.kde.org/maui/mauikit-filebrowsing";
> +    description = "MauiKit File Browsing utilities and controls";
> +    license = licenses.lgpl2Plus;
> +    maintainers = with maintainers; [ dotlambda ];

```suggestion
    maintainers = with maintainers; [ onny ];
```
