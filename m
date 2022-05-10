From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.reportengine: init at 0.30.dev0
Date: Tue, 10 May 2022 22:50:10 +0000
Message-ID: <171979.rc869735585@nixpkgs.nixlore.dev>
In-Reply-To: <171979.rc868048065@nixpkgs.nixlore.dev>
References: <171979@nixpkgs.nixlore.dev> <171979.rc868048065@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171979#discussion_r869735585
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reportengine/default.nix b/pkgs/development/python-modules/reportengine/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "eb612994b7f364e872301b4569b544648e95e587d803284ddb5610efc8f2170f";
> +  };
> +
> +  buildInputs = [ flit ];
> +  propagatedBuildInputs = [

I just tried that locally and it works fine. What kind of issue are you experiencing?
