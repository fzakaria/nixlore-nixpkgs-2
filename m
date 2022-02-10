From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] garage: init at 0.6.0
Date: Thu, 10 Feb 2022 11:21:34 +0000
Message-ID: <158741.rc803571200@nixpkgs.nixlore.dev>
In-Reply-To: <158741.patch.28486b2af825@nixpkgs.nixlore.dev>
References: <158741@nixpkgs.nixlore.dev> <158741.patch.28486b2af825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158741#discussion_r803571200
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/filesystems/garage/default.nix b/pkgs/tools/filesystems/garage/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  passthru = {
> +    tests.version = testVersion { package = garage; };
> +  };
> +
> +  meta = {
> +    description = "S3-compatible object store for small self-hosted geo-distributed deployments";
> +    homepage = "https://garagehq.deuxfleurs.fr";
> +    license = lib.licenses.agpl3;

That's a deprecated license identifier. It should be `agpl3Only` instead.
