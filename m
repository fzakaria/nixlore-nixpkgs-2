From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tanka: init at v0.11.1
Date: Sat, 08 Aug 2020 12:46:02 +0000
Message-ID: <94659.rc467461724@nixpkgs.nixlore.dev>
In-Reply-To: <94659.rc467417297@nixpkgs.nixlore.dev>
References: <94659@nixpkgs.nixlore.dev> <94659.rc467417297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94659#discussion_r467461724
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/tanka/default.nix b/pkgs/applications/networking/cluster/tanka/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildFlagsArray = [ "-ldflags=-s -w -X main.Version=${version}" ];
> +
> +  meta = with lib; {
> +    description = "Flexible, reusable and concise configuration for Kubernetes";
> +    homepage = "https://github.com/grafana/tanka/";
> +    license = licenses.asl20;
> +    maintainers = with maintainers; [ mikefaille ];
> +    platforms = platforms.linux ++ platforms.darwin;

Some people are working on it. Once there is more mature support, it would be nice to have these derivations (that probably work just fine) work immediately.
