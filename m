From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] homepage-dashboard: init at 0.6.21
Date: Wed, 12 Jul 2023 18:00:12 +0000
Message-ID: <243094.rc1261544922@nixpkgs.nixlore.dev>
In-Reply-To: <243094.r1526930248@nixpkgs.nixlore.dev>
References: <243094@nixpkgs.nixlore.dev> <243094.r1526930248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243094#discussion_r1261544922
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/homepage/server.nix b/pkgs/servers/homepage/server.nix
> @@ -0,0 +1,43 @@
> [...]
> +  pname = "homepage-server";
> +  version = "v0.6.21";
> +
> +  src = fetchFromGitHub {
> +    owner = "benphelps";
> +    repo = "homepage";
> +    rev = "${version}";
> +    sha256 = "sha256-kjxA02hJj/GAQ0fM1xTtXAnZSQgVyE+EMRrXis1Vr+o=";

```suggestion
  version = "0.6.21";

  src = fetchFromGitHub {
    owner = "benphelps";
    repo = "homepage";
    rev = "v${version}";
    sha256 = "sha256-kjxA02hJj/GAQ0fM1xTtXAnZSQgVyE+EMRrXis1Vr+o=";
```
