From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] scdl: init at 2.7.2
Date: Tue, 26 Jul 2022 12:07:06 +0000
Message-ID: <182961.rc929882401@nixpkgs.nixlore.dev>
In-Reply-To: <182961.patch.27a02db5844e@nixpkgs.nixlore.dev>
References: <182961@nixpkgs.nixlore.dev> <182961.patch.27a02db5844e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182961#discussion_r929882401
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/scdl/default.nix b/pkgs/tools/misc/scdl/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +  doCheck = false;
> +
> +  pythonImportsCheck = [ "scdl" ];
> +
> +  meta = with lib; {
> +    description = "Download Music from Souncloud";
> +    homepage = "https://github.com/flyingrub/scdl";
> +    license = licenses.gpl3Only;

I believe that's gpl2
https://github.com/flyingrub/scdl#license
