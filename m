From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libtransmission: init at 3.00
Date: Sat, 10 Apr 2021 14:49:52 +0000
Message-ID: <118998.rc611053926@nixpkgs.nixlore.dev>
In-Reply-To: <118998.patch.0666544982f4@nixpkgs.nixlore.dev>
References: <118998@nixpkgs.nixlore.dev> <118998.patch.0666544982f4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118998#discussion_r611053926
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtransmission/default.nix b/pkgs/development/libraries/libtransmission/default.nix
> @@ -0,0 +1,82 @@
> [...]
> +  inherit version;
> +
> +  src = fetchFromGitHub {
> +    owner = "transmission";
> +    repo = "transmission";
> +    rev = version;
> +    sha256 = "0ccg0km54f700x9p0jsnncnwvfnxfnxf7kcm7pcx1cj0vw78924z";
> +    fetchSubmodules = true;

Ideally those should be devendored but they are all from transmission, too so it is fine I think.
