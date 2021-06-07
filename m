From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clapper: init at 0.4.0
Date: Mon, 07 Jun 2021 15:08:20 +0000
Message-ID: <126080.rc646679543@nixpkgs.nixlore.dev>
In-Reply-To: <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
References: <126080@nixpkgs.nixlore.dev> <126080.patch.d4726d156e22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126080#discussion_r646679543
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/clapper/default.nix b/pkgs/applications/video/clapper/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner  = "Rafostar";
> +    repo   = pname;
> +    rev    = version;
> +    sha256 = "1761rp13a3kw6746y89bfdjyc2p156kq58y3rk2zygzryl6fpjf8";
> +  };
> +
> +  nativeBuildInputs = [

Double-check which of these dependencies are needed
