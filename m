From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Arianna
Date: Sun, 23 Apr 2023 20:12:58 +0000
Message-ID: <227816.rc1174637063@nixpkgs.nixlore.dev>
In-Reply-To: <227816.patch.c1ed71497a1e@nixpkgs.nixlore.dev>
References: <227816@nixpkgs.nixlore.dev> <227816.patch.c1ed71497a1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227816#discussion_r1174637063
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/arianna/default.nix b/pkgs/applications/misc/arianna/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +mkDerivation rec {
> +  pname = "arianna";
> +
> +  version = "1.0.0";
> +  src = fetchFromGitLab {
> +    domain = "invent.kde.org";
> +    owner = "graphics";
> +    repo = pname;

```suggestion
    repo = "arianna";
```
