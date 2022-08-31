From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] alertmanager-executor: init at unstable-2022-02-04 + module
Date: Wed, 31 Aug 2022 18:43:18 +0000
Message-ID: <189119.rc959906974@nixpkgs.nixlore.dev>
In-Reply-To: <189119.patch.800f5216beb6@nixpkgs.nixlore.dev>
References: <189119@nixpkgs.nixlore.dev> <189119.patch.800f5216beb6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189119#discussion_r959906974
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/alertmanager-executor/default.nix b/pkgs/servers/monitoring/alertmanager-executor/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  postInstall = ''
> +    mkdir -p $out/share
> +    cp -r $src/examples $out/share/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Execute command based on Prometheus alerts";
> +    longDescription = "Also known as prometheus-am-executor.";

This is not that long :^) I think we should be more verbose here.
