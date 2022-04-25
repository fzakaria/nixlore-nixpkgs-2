From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pouf: init at 0.4.1
Date: Mon, 25 Apr 2022 23:53:52 +0000
Message-ID: <170330.rc858109995@nixpkgs.nixlore.dev>
In-Reply-To: <170330.patch.68bc787f2df4@nixpkgs.nixlore.dev>
References: <170330@nixpkgs.nixlore.dev> <170330.patch.68bc787f2df4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170330#discussion_r858109995
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pouf/default.nix b/pkgs/tools/misc/pouf/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "mothsart";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0q7kj6x61xci8piax6vg3bsm9di11li7pm84vj13iwahdydhs1hn";
> +  };
> +
> +  cargoSha256 = "sha256:128fgdp74lyv5k054cdjxzwmyb5cyy0jq0a9l4bsc34122mznnq7";

```suggestion
  cargoSha256 = "128fgdp74lyv5k054cdjxzwmyb5cyy0jq0a9l4bsc34122mznnq7";
```
