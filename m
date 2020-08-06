From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hyp2mat: init at 0.0.17
Date: Thu, 06 Aug 2020 04:44:34 +0000
Message-ID: <94765.rc466142799@nixpkgs.nixlore.dev>
In-Reply-To: <94765.patch.4390d9b9f188@nixpkgs.nixlore.dev>
References: <94765@nixpkgs.nixlore.dev> <94765.patch.4390d9b9f188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94765#discussion_r466142799
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/hyp2mat/default.nix b/pkgs/applications/science/electronics/hyp2mat/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "hyp2mat";
> +  version = "0.0.17";
> +
> +  src = fetchFromGitHub {
> +    owner = "koendv";
> +    repo = "hyp2mat";
> +    rev = version;

```suggestion
    rev = "v${version}";
```

This doesn't build right now because you are missing the v in the tag name.
