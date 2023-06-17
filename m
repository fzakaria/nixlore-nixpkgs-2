From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] slipstream: init at 1.9.1
Date: Sat, 17 Jun 2023 15:43:31 +0000
Message-ID: <237651.rc1233082584@nixpkgs.nixlore.dev>
In-Reply-To: <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
References: <237651@nixpkgs.nixlore.dev> <237651.patch.a103593b3bb8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237651#discussion_r1233082584
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/games/slipstream/default.nix b/pkgs/tools/games/slipstream/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  pname = "slipstream";
> +  version = "1.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "Vhati";
> +    repo = "Slipstream-Mod-Manager";
> +    rev = "v${version}";
> +    sha256 = "sha256-F+o94Oh9qxVdfgwdmyOv+WZl1BjQuzhQWaVrAgScgIU=";

```suggestion
    hash = "sha256-F+o94Oh9qxVdfgwdmyOv+WZl1BjQuzhQWaVrAgScgIU=";
```
