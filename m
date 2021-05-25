From: "critbase" <critbase@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kotlin-language-server: init at 1.1.1
Date: Tue, 25 May 2021 02:48:11 +0000
Message-ID: <118348.rc638415717@nixpkgs.nixlore.dev>
In-Reply-To: <118348.rc638113577@nixpkgs.nixlore.dev>
References: <118348@nixpkgs.nixlore.dev> <118348.rc638113577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118348#discussion_r638415717
X-GitHub-Login: critbase
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/kotlin-language-server/default.nix b/pkgs/development/tools/kotlin-language-server/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  pname = "kotlin-language-server";
> +  inherit version;
> +  src = fetchFromGitHub {
> +    owner = "fwcd";
> +    repo = "kotlin-language-server";
> +    rev = version;
> +    sha256 = "4z6rpu3FYQRLNYeDo3NvTGTrV2/CMzUvQ+X3ZGNqszc=";
> +  };

oh, good catch. thanks, doing this now.
