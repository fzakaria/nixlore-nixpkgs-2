From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mongodb-compass: 1.32.2 -> 1.32.4
Date: Mon, 25 Jul 2022 08:56:31 +0000
Message-ID: <182745.rc928630222@nixpkgs.nixlore.dev>
In-Reply-To: <182745.patch.67481ad92933@nixpkgs.nixlore.dev>
References: <182745@nixpkgs.nixlore.dev> <182745.patch.67481ad92933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182745#discussion_r928630222
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/mongodb-compass/default.nix b/pkgs/tools/misc/mongodb-compass/default.nix
> @@ -82,10 +82,12 @@ let
> [...]
>          url = "https://downloads.mongodb.com/compass/mongodb-compass_${version}_amd64.deb";
> -        sha256 = "sha256-ceQp4EiLEWy8niGC0uUdWJrvmdt9Ijt29YdLt7vtcyY=";
> +        sha256 = "sha256-w66ky83VkPhoa4OibzcsaLSWhoI4DQvUGWaKsBuCB7Q=";
>        }
>      else
>        throw "MongoDB compass is not supported on ${stdenv.hostPlatform.system}";
> +      # NOTE While MongoDB Compass is available to darwin, I do not have resources to test it
> +      # Feel free to make a PR adding support if desired

We don't need to add such comments but now that you added it we can also keep it 🙃
