From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] new python population genetics modules
Date: Tue, 27 Jun 2023 21:11:47 +0000
Message-ID: <240183.rc1244365183@nixpkgs.nixlore.dev>
In-Reply-To: <240183.patch.ddc7a6c810e0@nixpkgs.nixlore.dev>
References: <240183@nixpkgs.nixlore.dev> <240183.patch.ddc7a6c810e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240183#discussion_r1244365183
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyslim/default.nix b/pkgs/development/python-modules/pyslim/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  pname = "pyslim";
> +  version = "1.0.3";
> +  format = "pyproject";
> +  disabled = pythonOlder "3.7";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0517efe4071d4699ef93bcc6798616c1e87e7e8144392663cf7a538d7f0a3a70";

same here
