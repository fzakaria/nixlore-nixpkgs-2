From: "Patryk27" <Patryk27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/containers: allow containers with long names to create private networks
Date: Fri, 26 Feb 2021 16:50:03 +0000
Message-ID: <100433.rc583775741@nixpkgs.nixlore.dev>
In-Reply-To: <100433.rc583203132@nixpkgs.nixlore.dev>
References: <100433@nixpkgs.nixlore.dev> <100433.rc583203132@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100433#discussion_r583775741
X-GitHub-Login: Patryk27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-names.nix b/nixos/tests/containers-names.nix
> @@ -0,0 +1,37 @@
> +import ./make-test-python.nix ({ pkgs, ...} : {
> +  name = "containers-names";
> +  meta = with pkgs.stdenv.lib.maintainers; {
> +    maintainers = [ patryk27 ];
> +  };

Fix'd, thanks 🙁
