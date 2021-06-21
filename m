From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.libdecsync: init at 1.7.1
Date: Mon, 21 Jun 2021 10:09:55 +0000
Message-ID: <127632.rc655247785@nixpkgs.nixlore.dev>
In-Reply-To: <127632.patch.850a7fb1c4ea@nixpkgs.nixlore.dev>
References: <127632@nixpkgs.nixlore.dev> <127632.patch.850a7fb1c4ea@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127632#discussion_r655247785
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/libdecsync/default.nix b/pkgs/development/python-modules/libdecsync/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +
> +  src = python3Packages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "IcdOOgkj3sfLuP+pkSEaHmqot+km3wLJNx+H/4ONz+g=";
> +  };
> +
> +  meta = with lib; {
> +    description = "libdecsync is a Python3 wrapper around libdecsync for synchronizing using DecSync";

We probably need to include libdecsync somewhere, right?
