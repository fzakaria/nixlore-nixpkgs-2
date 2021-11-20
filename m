From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add genofire (me)
Date: Sat, 20 Nov 2021 11:30:33 +0000
Message-ID: <146743.rc753665589@nixpkgs.nixlore.dev>
In-Reply-To: <146743.patch.39d1d1893bbd@nixpkgs.nixlore.dev>
References: <146743@nixpkgs.nixlore.dev> <146743.patch.39d1d1893bbd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146743#discussion_r753665589
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gotify-desktop/default.nix b/pkgs/tools/misc/gotify-desktop/default.nix
> @@ -21,6 +21,6 @@ rustPlatform.buildRustPackage rec {
>      description = "Small Gotify daemon to send messages as desktop notifications";
>      homepage = "https://github.com/desbma/gotify-desktop";
>      license = licenses.gpl3Plus;
> -    maintainers = [ maintainers.bryanasdev000 ];
> +    maintainers = [ maintainers.bryanasdev000 maintainers.genofire ];

When there are multiple maintainers, we prefer this way:

```suggestion
    maintainers = with maintainers; [ bryanasdev000 genofire ];
```
