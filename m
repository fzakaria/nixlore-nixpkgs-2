From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plover: add dev-with-plugins
Date: Sun, 24 Jan 2021 11:04:12 +0000
Message-ID: <110658.rc563274900@nixpkgs.nixlore.dev>
In-Reply-To: <110658.patch.a09ccdbe6051@nixpkgs.nixlore.dev>
References: <110658@nixpkgs.nixlore.dev> <110658.patch.a09ccdbe6051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110658#discussion_r563274900
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/plover/default.nix b/pkgs/applications/misc/plover/default.nix
> @@ -1,7 +1,24 @@
> [...]
> +  requests-futures = with python36Packages; buildPythonPackage rec {
> +    pname = "requests-futures";
> +    version = "1.0.0";
> +
> +    src = fetchFromGitHub {
> +      owner = "ross";
> +      repo = "requests-futures";
> +      rev = "d5cbf487c010dd84c4e030e279d48e7179e35335";

Please either fetch a tag or change the version to unstable-XXXX-XX-XX.
