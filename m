From: "nialov" <nialov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitmux: inti at 0.7.10
Date: Sun, 30 Jan 2022 13:24:06 +0000
Message-ID: <154304.rc795181696@nixpkgs.nixlore.dev>
In-Reply-To: <154304.rc794723338@nixpkgs.nixlore.dev>
References: <154304@nixpkgs.nixlore.dev> <154304.rc794723338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154304#discussion_r795181696
X-GitHub-Login: nialov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gitmux/default.nix b/pkgs/applications/misc/gitmux/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  doInstallCheck = true;
> +  installCheckPhase = ''
> +    runHook preInstallCheck
> +
> +    $out/bin/gitmux --help > /dev/null
> +
> +    runHook postInstallCheck
> +  '';

Thank you, added the suggested changes.
