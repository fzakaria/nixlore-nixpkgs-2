From: "caugner" <caugner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud-client: 3.1.3 -> 3.2.0
Date: Wed, 21 Apr 2021 13:01:21 +0000
Message-ID: <120051.rc617510883@nixpkgs.nixlore.dev>
In-Reply-To: <120051.patch.7a89726eb0dc@nixpkgs.nixlore.dev>
References: <120051@nixpkgs.nixlore.dev> <120051.patch.7a89726eb0dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120051#discussion_r617510883
X-GitHub-Login: caugner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/nextcloud-client/default.nix b/pkgs/applications/networking/nextcloud-client/default.nix
> @@ -20,13 +20,13 @@
> [...]
> +  version = "3.2.0";
>  
>    src = fetchFromGitHub {
>      owner = "nextcloud";
>      repo = "desktop";
>      rev = "v${version}";
> -    sha256 = "sha256-8Ql6tOvWOjAvMJA87WlT9TbpnbciBsjDxRuYlMVi/m8=";
> +    sha256 = "1nklsa2lx9ayjp8rk1mycjysqqmnq47djig0wygzna5mycl3ji06";

I think we should keep the `sha256-` prefix.

```suggestion
    sha256 = "sha256-1nklsa2lx9ayjp8rk1mycjysqqmnq47djig0wygzna5mycl3ji06";
```
