From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] electronim: init at 0.0.102
Date: Fri, 22 Sep 2023 19:59:51 +0000
Message-ID: <256730.rc1334770971@nixpkgs.nixlore.dev>
In-Reply-To: <256730@nixpkgs.nixlore.dev>
References: <256730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256730#discussion_r1334770971
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/electronim/default.nix b/pkgs/applications/networking/instant-messengers/electronim/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-DNEhptYu9JV0jQw3q4BIEdPiIHejHei1r7gznvKL37I=";
> +  };
> +
> +  patches = [ ./remove-electron-package-json.patch ];
> +
> +  postPatch = ''
> +    cp ${./package-lock.json} package-lock.json

Including a huge `package-lock.json` in nixpkgs is considered unacceptable by some committers. Could you please try upstreaming it?
