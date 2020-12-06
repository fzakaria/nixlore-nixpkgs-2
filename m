From: "poita66" <poita66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Sun, 06 Dec 2020 01:47:00 +0000
Message-ID: <103941.rc536931744@nixpkgs.nixlore.dev>
In-Reply-To: <103941.rc535422601@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev> <103941.rc535422601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#discussion_r536931744
X-GitHub-Login: poita66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnest2d/default.nix b/pkgs/development/libraries/libnest2d/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "Ultimaker";
> +    repo = "libnest2d";
> +    rev = "31391fd173249ad9b906390058e13b09238fadc8";
> +    sha256 = "1hzqi4z55x76rss3xk7hfqhy9hcaq2jaav5jqxa1aqmbvarr2gla";
> +  };
> +
> +  buildInputs = [ python3 ];

Thanks for picking those up @gebner! I've applied those changes.
