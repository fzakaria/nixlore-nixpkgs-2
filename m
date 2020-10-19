From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysychonaut: init at 0.6.0
Date: Mon, 19 Oct 2020 19:13:32 +0000
Message-ID: <101063.rc508000586@nixpkgs.nixlore.dev>
In-Reply-To: <101063.patch.0e9c5297fefa@nixpkgs.nixlore.dev>
References: <101063@nixpkgs.nixlore.dev> <101063.patch.0e9c5297fefa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101063#discussion_r508000586
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysychonaut/default.nix b/pkgs/development/python-modules/pysychonaut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  propagatedBuildInputs = [ requests requests-cache beautifulsoup4 ];
> +
> +  pythonImportsCheck = [ "pysychonaut" ];
> +
> +  meta = with stdenv.lib; {
> +    description = "Unofficial python api for Erowid, PsychonautWiki and AskTheCaterpillar";
> +    homepage = "https://github.com/OpenJarbas/PySychonaut";
> +    license = licenses.asl20;

please add yourself as maintainer
