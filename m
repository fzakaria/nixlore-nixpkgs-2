From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tracee: init at 0.7.0
Date: Wed, 09 Mar 2022 18:55:07 +0000
Message-ID: <163477.rc822979843@nixpkgs.nixlore.dev>
In-Reply-To: <163477.rc822956058@nixpkgs.nixlore.dev>
References: <163477@nixpkgs.nixlore.dev> <163477.rc822956058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163477#discussion_r822979843
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/tracee/default.nix b/pkgs/tools/security/tracee/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +
> +    $out/bin/tracee-rules --help
> +
> +    runHook postInstallCheck
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://aquasecurity.github.io/tracee";

I was trying that link out but yeah it didnt work. I didnt mean to commit that one
