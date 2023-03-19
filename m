From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ultrablue-server: init at unstable-2023-01-25
Date: Sun, 19 Mar 2023 22:40:23 +0000
Message-ID: <222062.rc1141486641@nixpkgs.nixlore.dev>
In-Reply-To: <222062.patch.8d3f59cd55f8@nixpkgs.nixlore.dev>
References: <222062@nixpkgs.nixlore.dev> <222062.patch.8d3f59cd55f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222062#discussion_r1141486641
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ultrablue-server/default.nix b/pkgs/os-specific/linux/ultrablue-server/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "ANSSI-FR";
> +    repo = "ultrablue";
> +    # Do not use a more recent
> +    rev = "tags/fosdem-2023";
> +    hash = "sha256-rnUbgZI+SycYCDUoSziOy+WxRFvyM3XJWJnk3+t0eb4=";
> +    # rev = "6de04af6e353e38c030539c5678e5918f64be37e";

```suggestion
```
