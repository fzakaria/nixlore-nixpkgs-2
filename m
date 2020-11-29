From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] whatmp3: init at 3.8
Date: Sun, 29 Nov 2020 00:58:04 +0000
Message-ID: <92296.rc532125654@nixpkgs.nixlore.dev>
In-Reply-To: <92296.patch.6329518af371@nixpkgs.nixlore.dev>
References: <92296@nixpkgs.nixlore.dev> <92296.patch.6329518af371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92296#discussion_r532125654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/whatmp3/default.nix b/pkgs/applications/audio/whatmp3/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "whatmp3";
> +  version = "3.8";
> +  src = fetchFromGitHub {
> +    rev = "v3.8";
> +    owner = "RecursiveForest";
> +    repo = "whatmp3";
> +    sha256 = "0vqczxdk90sdld0yxgc1kknlyszmb4ys1bhr53n39nbhgwssh1df";

```suggestion
    owner = "RecursiveForest";
    repo = "whatmp3";
    rev = "v${version}";
    sha256 = "0vqczxdk90sdld0yxgc1kknlyszmb4ys1bhr53n39nbhgwssh1df";
```
