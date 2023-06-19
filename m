From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libnut: init at unstable-2020-11-06
Date: Mon, 19 Jun 2023 06:25:05 +0000
Message-ID: <194104.rc1233578232@nixpkgs.nixlore.dev>
In-Reply-To: <194104.rc1233409824@nixpkgs.nixlore.dev>
References: <194104@nixpkgs.nixlore.dev> <194104.rc1233409824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194104#discussion_r1233578232
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libnut/default.nix b/pkgs/development/libraries/libnut/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    url = "https://git.ffmpeg.org/nut.git";
> +    rev = "12f6a7af3e0f34fd957cf078b66f072d3dc695b3";
> +    sha256 = "1wgl2mb9482c1j3yac0v2ilfjs7gb9mhw9kjnrmlj9kp0whm4l1j";
> +  };
> +
> +  sourceRoot = "${src.name}/src/trunk";
> +  patches = [ ./prefix.patch ];
> +  dontConfigure = true;

> The sourceRoot still seems to be required. Do you know a way it can also be removed?

I don't think you can avoid it. It's not that bad.
