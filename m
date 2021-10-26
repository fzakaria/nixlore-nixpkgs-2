From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] eww: init at 0.2.0
Date: Tue, 26 Oct 2021 23:47:21 +0000
Message-ID: <143037.rc737002301@nixpkgs.nixlore.dev>
In-Reply-To: <143037.patch.d561156d719f@nixpkgs.nixlore.dev>
References: <143037@nixpkgs.nixlore.dev> <143037.patch.d561156d719f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143037#discussion_r737002301
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/eww/default.nix b/pkgs/applications/window-managers/eww/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  # requires unstable rust features
> +  RUSTC_BOOTSTRAP = 1;
> +
> +  meta = with lib; {
> +    description = "ElKowars wacky widgets";
> +    homepage = "https://github.com/elkowar/eww";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ figsoda ];

```suggestion
    maintainers = with maintainers; [ figsoda legendofmiracles ];
```
I'd also like to be a maintainer
