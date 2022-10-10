From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nusmv: init at 2.6.0
Date: Mon, 10 Oct 2022 05:17:35 +0000
Message-ID: <195226.rc990918660@nixpkgs.nixlore.dev>
In-Reply-To: <195226.rc990844680@nixpkgs.nixlore.dev>
References: <195226@nixpkgs.nixlore.dev> <195226.rc990844680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195226#discussion_r990918660
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/nusmv/default.nix b/pkgs/applications/science/logic/nusmv/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    sha256 = "1370x2vwjndv9ham5q399nn84hvhm1gj1k7pq576qmh4pi12xc8i";
> +  };
> +
> +
> +  nativeBuildInputs = [ autoPatchelfHook ];
> +
> +  installPhase = ''
> +    mkdir $out

You are correct. Thanks!
