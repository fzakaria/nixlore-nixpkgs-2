From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qdrant: init at 0.9.1
Date: Sun, 28 Aug 2022 21:01:18 +0000
Message-ID: <188617.rc956781335@nixpkgs.nixlore.dev>
In-Reply-To: <188617.patch.a5a90c4edd89@nixpkgs.nixlore.dev>
References: <188617@nixpkgs.nixlore.dev> <188617.patch.a5a90c4edd89@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188617#discussion_r956781335
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/search/qdrant/default.nix b/pkgs/servers/search/qdrant/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "qdrant";
> +  version = "0.9.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "qdrant";
> +    repo = "qdrant";
> +    rev = "refs/tags/v${version}"; # just v${version} fails to unpack as there is a branch of the same name

```suggestion
    rev = "refs/tags/v${version}";
```
