From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] python3Packages.slugid: init 2.0.0
Date: Tue, 12 Oct 2021 20:51:22 +0000
Message-ID: <141409.rc727494622@nixpkgs.nixlore.dev>
In-Reply-To: <141409.patch.4a8cc41e28b7@nixpkgs.nixlore.dev>
References: <141409@nixpkgs.nixlore.dev> <141409.patch.4a8cc41e28b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141409#discussion_r727494622
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/slugid/default.nix b/pkgs/development/python-modules/slugid/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  propagatedBuildInputs = with python3.pkgs; [ tox twine ];
> +
> +  meta = with lib; {
> +    description = "Compress UUIDs. a URL-safe base64 UUID encoder for generating 22 character slugs";
> +    homepage = "https://github.com/taskcluster/slugid.py";
> +    license = licenses.mpl20;
> +    #maintainers = [];

That needs to be set.
