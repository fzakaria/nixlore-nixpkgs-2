From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] darktile: 0.0.10 -> 0.0.11
Date: Wed, 06 Dec 2023 08:36:07 +0000
Message-ID: <259867.rc1416920999@nixpkgs.nixlore.dev>
In-Reply-To: <259867.patch.3bff45aac60a@nixpkgs.nixlore.dev>
References: <259867@nixpkgs.nixlore.dev> <259867.patch.3bff45aac60a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259867#discussion_r1416920999
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/terminal-emulators/darktile/default.nix b/pkgs/applications/terminal-emulators/darktile/default.nix
> @@ -12,20 +11,23 @@
> [...]
> +  version = "0.0.11";
>  
>    src = fetchFromGitHub {
>      owner = "liamg";
>      repo = "darktile";
>      rev = "v${version}";
> -    sha256 = "0pdj4yv3qrq56gb67p85ara3g8qrzw5ha787bl2ls4vcx85q7303";
> +    sha256 = "sha256-M3vySAyYwqscR9n0GGXp1ttO/mhdSCponZNYJRBBI18=";

```suggestion
    hash = "sha256-M3vySAyYwqscR9n0GGXp1ttO/mhdSCponZNYJRBBI18=";
```
