From: "propet" <propet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kingstvis: init at 3.6.1
Date: Fri, 14 Jul 2023 12:07:12 +0000
Message-ID: <243315.rc1263660134@nixpkgs.nixlore.dev>
In-Reply-To: <243315.rc1263006129@nixpkgs.nixlore.dev>
References: <243315@nixpkgs.nixlore.dev> <243315.rc1263006129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243315#discussion_r1263660134
X-GitHub-Login: propet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/kingstvis/default.nix b/pkgs/applications/science/electronics/kingstvis/default.nix
> @@ -0,0 +1,72 @@
> [...]
> +    # Install udev rule
> +    install -Dvm644 ${pkg.outPath}/Driver/99-Kingst.rules  \
> +      $out/lib/udev/rules.d/99-Kingst.rules
> +  '';
> +
> +  meta = {
> +    description = "Kingst Virtual Instruments Studio. Software for logic analyzers.";
> +    homepage = "http://www.qdkingst.com/";

cheap Chinese electronics
