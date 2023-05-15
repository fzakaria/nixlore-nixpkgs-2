From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] sfwbar: init at `v1.0_beta11`
Date: Mon, 15 May 2023 14:13:57 +0000
Message-ID: <232048.rc1193906262@nixpkgs.nixlore.dev>
In-Reply-To: <232048.patch.0ad179706e86@nixpkgs.nixlore.dev>
References: <232048@nixpkgs.nixlore.dev> <232048.patch.0ad179706e86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232048#discussion_r1193906262
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/sfwbar/default.nix b/pkgs/applications/misc/sfwbar/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "sfwbar";
> +  version = "v1.0_beta11";
> +
> +  src = fetchFromGitHub {
> +    owner = "LBCrion";
> +    repo = pname;
> +    rev = version;

```suggestion
    rev = "v${version}";
```
