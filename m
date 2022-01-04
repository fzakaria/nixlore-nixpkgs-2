From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] seahub: init at 8.0.8
Date: Tue, 04 Jan 2022 00:37:23 +0000
Message-ID: <153388.rc777768263@nixpkgs.nixlore.dev>
In-Reply-To: <153388.patch.62741c1df92d@nixpkgs.nixlore.dev>
References: <153388@nixpkgs.nixlore.dev> <153388.patch.62741c1df92d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153388#discussion_r777768263
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/seahub/default.nix b/pkgs/applications/networking/seahub/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +python.pkgs.buildPythonApplication rec {
> +  pname = "seahub";
> +  version = "8.0.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "haiwen";
> +    repo = "seahub";
> +    rev = "c51346155b2f31e038c3a2a12e69dcc6665502e2"; # using a fixed revision because upstream may re-tag releases :/

Was upstream made aware of this problem? I remember that they retagged a version of seafile-client back when I maintained its Nix package and their excuse was that it was some intern's mistake or so.
