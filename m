From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cisco-packet-tracer: init at 7.3.1 and 8.0.1
Date: Thu, 26 Aug 2021 16:31:00 +0000
Message-ID: <135789.rc696795302@nixpkgs.nixlore.dev>
In-Reply-To: <135789.rc696790999@nixpkgs.nixlore.dev>
References: <135789@nixpkgs.nixlore.dev> <135789.rc696790999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135789#discussion_r696795302
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cisco-packet-tracer/cisco-packet-tracer7.nix b/pkgs/applications/networking/cisco-packet-tracer/cisco-packet-tracer7.nix
> @@ -0,0 +1,83 @@
> +# based on: https://gist.github.com/buckley310/b4e718e71fb1c7403fb4ceb8fabbc1c4
> +{ lib
> +, stdenv
> +, dpkg
> +, makeWrapper
> +, buildFHSUserEnvBubblewrap
> +, makeDesktopItem
> +}:

The dependencies are provided from the pkgs parameter.

I am testing both packages locally on my machine.

I will need someone to test it if it launches and works correctly but it works on my machine.
