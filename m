From: "evils" <evils@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad.libraries.packages3d: reduce size to allow caching
Date: Fri, 25 Aug 2023 22:18:59 +0000
Message-ID: <248517.rc1306185941@nixpkgs.nixlore.dev>
In-Reply-To: <248517.rc1299653481@nixpkgs.nixlore.dev>
References: <248517@nixpkgs.nixlore.dev> <248517.rc1299653481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248517#discussion_r1306185941
X-GitHub-Login: evils
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stepreduce/default.nix b/pkgs/applications/misc/stepreduce/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchFromGitLab {
> +    owner = "sethhillbrand";
> +    repo = "stepreduce";
> +    rev = "e89091c33b67e2a18584e1fe3560bfd48ae98773";
> +    hash = "sha256-bCseBQ6J3sWFt0kzaRkV11lwzOGvNPebvQ6w4OJaMBs=";
> +  };
> +
> +  installPhase = "install -Dm755 stepreduce $out/bin/stepreduce";

woeps, i let the the style discussion distracted me from this
sorry for the late response, i've included the suggestion, thanks
(it's such an easy thing to miss, is there a better way to do this?)
