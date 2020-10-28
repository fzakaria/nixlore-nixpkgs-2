From: "djanatyn" <djanatyn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zalgo: init at unstable-2020-08-26
Date: Wed, 28 Oct 2020 02:28:55 +0000
Message-ID: <101428.rc513142294@nixpkgs.nixlore.dev>
In-Reply-To: <101428.rc512859667@nixpkgs.nixlore.dev>
References: <101428@nixpkgs.nixlore.dev> <101428.rc512859667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101428#discussion_r513142294
X-GitHub-Login: djanatyn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/zalgo/default.nix b/pkgs/tools/misc/zalgo/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +stdenv.mkDerivation rec {
> +  pname = "zalgo-unstable";
> +  version = "2020-08-26";
> +
> +  src = fetchFromGitHub {
> +    owner = "lunasorcery";
> +    repo = "zalgo";
> +    rev = version;

I looked at some other examples and updated again, which I think is more in line with the established convention and notes in the nixpkgs manual.
