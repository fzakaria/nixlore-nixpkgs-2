From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kwin: add optional dependency libqaccessibilityclient
Date: Wed, 03 Nov 2021 16:19:00 +0000
Message-ID: <144286.rc742112252@nixpkgs.nixlore.dev>
In-Reply-To: <144286.patch.b7bdb154f622@nixpkgs.nixlore.dev>
References: <144286@nixpkgs.nixlore.dev> <144286.patch.b7bdb154f622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144286#discussion_r742112252
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libqaccessibilityclient/default.nix b/pkgs/development/libraries/libqaccessibilityclient/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  dontWrapQtApps = true;
> +
> +  meta = with lib; {
> +    description = "Accessibilty tools helper library, used e.g. by screen readers";
> +    homepage = "https://github.com/KDE/libqaccessibilityclient";
> +    maintainers = with maintainers; [ artturin ];
> +    license = licenses.lgpl3Only; # or lgpl21Only

```suggestion
    license = with licenses; [ lgpl3Only /* or */ lgpl21Only ];
```
