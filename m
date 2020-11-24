From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pysychonaut: init at 0.6.0
Date: Tue, 24 Nov 2020 01:16:14 +0000
Message-ID: <101063.rc529099688@nixpkgs.nixlore.dev>
In-Reply-To: <101063.rc529093776@nixpkgs.nixlore.dev>
References: <101063@nixpkgs.nixlore.dev> <101063.rc529093776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101063#discussion_r529099688
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pysychonaut/default.nix b/pkgs/development/python-modules/pysychonaut/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  propagatedBuildInputs = [ requests requests-cache beautifulsoup4 ];
> +
> +  pythonImportsCheck = [ "pysychonaut" ];
> +
> +  meta = with lib; {
> +    description = "Unofficial python api for Erowid, PsychonautWiki and AskTheCaterpillar";
> +    homepage = "https://github.com/OpenJarbas/PySychonaut";
> +    maintainers = [ maintainers.ivar ];

IMO your proposal looks a bit worse, and functionality wise it does not improve anything. I only need one entry of the `maintainers` list, no need for everything to be in scope.

There are no guidelines on this as far as i know, so  i think this should be fine.
