From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] muso: init at 2.0.0
Date: Tue, 16 Feb 2021 10:13:35 +0000
Message-ID: <113289.rc576703949@nixpkgs.nixlore.dev>
In-Reply-To: <113289.patch.3d4bc22ea505@nixpkgs.nixlore.dev>
References: <113289@nixpkgs.nixlore.dev> <113289.patch.3d4bc22ea505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113289#discussion_r576703949
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/muso/default.nix b/pkgs/applications/audio/muso/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +
> +buildRustPackage rec {
> +  pname = "muso";
> +  version = "2.0.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "quebin31";
> +    repo = "muso";


```suggestion
    repo = pname;
```

Not a blocker, more of a commonly done thing.
