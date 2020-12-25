From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] checkov: init at 1.0.674
Date: Fri, 25 Dec 2020 23:22:07 +0000
Message-ID: <107028.rc548921314@nixpkgs.nixlore.dev>
In-Reply-To: <107028.patch.7dc9da6eede8@nixpkgs.nixlore.dev>
References: <107028@nixpkgs.nixlore.dev> <107028.patch.7dc9da6eede8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107028#discussion_r548921314
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/deep_merge/default.nix b/pkgs/development/python-modules/deep_merge/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  version = "0.0.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "tUQV+Qk0xC4zQRTihky01OczWzStOW41rYYQyWBlpH4=";
> +  };
> +
> +  propagatedBuildInputs = [

Isn't this just required for the tests?
