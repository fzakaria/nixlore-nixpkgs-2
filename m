From: "D4ndellion" <D4ndellion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vsci: init at 7.0.12
Date: Sun, 06 Sep 2020 00:27:59 +0000
Message-ID: <97054.rc484003683@nixpkgs.nixlore.dev>
In-Reply-To: <97054.rc484000310@nixpkgs.nixlore.dev>
References: <97054@nixpkgs.nixlore.dev> <97054.rc484000310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97054#discussion_r484003683
X-GitHub-Login: D4ndellion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/vcsi/default.nix b/pkgs/tools/video/vcsi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  propagatedBuildInputs = with python3Packages; [
> +    numpy
> +    pillow
> +    jinja2
> +    texttable
> +    parsedatetime
> +    nose

no Idea where I got that from frankly.
