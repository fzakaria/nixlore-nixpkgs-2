From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] offpunk: init at 1.4
Date: Sun, 03 Jul 2022 18:03:14 +0000
Message-ID: <179888.rc912518958@nixpkgs.nixlore.dev>
In-Reply-To: <179888.rc912364189@nixpkgs.nixlore.dev>
References: <179888@nixpkgs.nixlore.dev> <179888.rc912364189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179888#discussion_r912518958
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/offpunk/default.nix b/pkgs/applications/networking/browsers/offpunk/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +    rev = "v${finalAttrs.version}";
> +    sha256 = "04dzkzsan1cnrslsvfgn1whpwald8xy34wqzvq81hd2mvw9a2n69";
> +  };
> +
> +  buildInputs = [ makeWrapper ] ++ otherDependencies ++ pythonDependencies;
> +
> +  installPhase = ''
> +    install -D ./offpunk.py $out/bin/offpunk

Yes, I meant that..
