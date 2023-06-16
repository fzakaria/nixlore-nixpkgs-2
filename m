From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tart: init at 1.5.0
Date: Fri, 16 Jun 2023 05:21:32 +0000
Message-ID: <238044.rc1231787201@nixpkgs.nixlore.dev>
In-Reply-To: <238044.patch.ce5528bc1b1b@nixpkgs.nixlore.dev>
References: <238044@nixpkgs.nixlore.dev> <238044.patch.ce5528bc1b1b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238044#discussion_r1231787201
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/darwin/tart/default.nix b/pkgs/os-specific/darwin/tart/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    ln -s ../Applications/tart.app/Contents/MacOS/tart $out/bin/tart
> +    runHook postInstall
> +  '';
> +
> +  meta = with lib; {
> +    description = "macOS VMs on Apple Silicon to use in CI and other automations";
> +    homepage = "https://github.com/cirruslabs/tart";
> +    license = licenses.agpl3Only;

> https://github.com/cirruslabs/tart/blob/main/LICENSE
> Fair Source License, version 0.9
