From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rofi-bluetooth: init at unstable-2021-03-05
Date: Fri, 09 Sep 2022 21:18:50 +0000
Message-ID: <185883.rc967489527@nixpkgs.nixlore.dev>
In-Reply-To: <185883.patch.a6fe2a02eb73@nixpkgs.nixlore.dev>
References: <185883@nixpkgs.nixlore.dev> <185883.patch.a6fe2a02eb73@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185883#discussion_r967489527
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rofi-bluetooth/default.nix b/pkgs/applications/misc/rofi-bluetooth/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "rofi-bluetooth";
> +  version = "unstable-2021-03-05";
> +
> +  src = fetchFromGitHub {
> +    repo = pname;
> +    owner = "nickclyde";

```suggestion
    owner = "nickclyde";
    repo = "rofi-bluetooth";
```
