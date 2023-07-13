From: "sequencer" <sequencer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sv-lang: init at 3.0
Date: Thu, 13 Jul 2023 18:29:48 +0000
Message-ID: <237952.rc1262924371@nixpkgs.nixlore.dev>
In-Reply-To: <237952.patch.a6b6203b6d2c@nixpkgs.nixlore.dev>
References: <237952@nixpkgs.nixlore.dev> <237952.patch.a6b6203b6d2c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237952#discussion_r1262924371
X-GitHub-Login: sequencer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/sv-lang/default.nix b/pkgs/applications/science/electronics/sv-lang/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +stdenv.mkDerivation rec {
> +  # its another name `slang` coincides with https://www.jedsoft.org/slang/
> +  pname = "sv-lang";
> +  version = "3.0";
> +
> +  src = fetchFromGitHub {
> +    owner = "MikePopoloski";
> +    repo = pname;

```suggestion
    repo = "slang";
```
