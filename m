From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fedora-coreos-config-transpiler: init at 0.6.0
Date: Fri, 19 Jun 2020 06:58:27 +0000
Message-ID: <91057.rc442665543@nixpkgs.nixlore.dev>
In-Reply-To: <91057.rc442497644@nixpkgs.nixlore.dev>
References: <91057@nixpkgs.nixlore.dev> <91057.rc442497644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91057#discussion_r442665543
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix b/pkgs/development/tools/fedora-coreos-config-transpiler/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +    mv $out/bin/{internal,fcct}
> +  '';
> +
> +  meta = {
> +    description = "Translates Fedora CoreOS configs into Ignition configs";
> +    license = licenses.asl20;
> +    homepage = "https://github.com/coreos/fcct";
> +    maintainers = with maintainers; [elijahcaine ruuda];

Thanks, applied.
