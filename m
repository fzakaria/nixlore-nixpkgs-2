From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.pyobjc: repackage 7.1
Date: Thu, 08 Apr 2021 22:01:44 +0000
Message-ID: <118854.rc610144850@nixpkgs.nixlore.dev>
In-Reply-To: <118854.patch.28f7cbd82337@nixpkgs.nixlore.dev>
References: <118854@nixpkgs.nixlore.dev> <118854.patch.28f7cbd82337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118854#discussion_r610144850
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyobjc/default.nix b/pkgs/development/python-modules/pyobjc/default.nix
> @@ -1,22 +1,476 @@
> [...]
> +    pyobjc-core = {
> +      frameworks = [ Carbon Cocoa ];
> +      buildInputs = [ libffi ];
> +      deps = [ setuptools ];
> +      skipCoreDep = true;
> +    };
> +
> +    pyobjc-framework-AVFoundation = {

I think I want to compare this list to the one I generated a while ago just to be sure https://github.com/NixOS/nixpkgs/pull/102306/files#diff-5e39f153e7ec38ba21422b8d82732044a0b0d899f463e5d3a9251cbdc38016e0R47.
