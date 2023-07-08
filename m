From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iperf3d: init at 1.0.0
Date: Sat, 08 Jul 2023 13:16:30 +0000
Message-ID: <241947.rc1257265625@nixpkgs.nixlore.dev>
In-Reply-To: <241947.rc1257254165@nixpkgs.nixlore.dev>
References: <241947@nixpkgs.nixlore.dev> <241947.rc1257254165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241947#discussion_r1257265625
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/iperf3d/default.nix b/pkgs/tools/networking/iperf3d/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +
> +  src = fetchFromGitHub {
> +    owner = "wobcom";
> +    repo = pname;
> +    rev = "v${version}";
> +    hash = "sha256-pMwGoBgFRVY+H51k+YCamzHgBoaJVwEVqY0CvMPvE0w=";
> +  };
> +

I have now added a wrapper which ensures that `iperf3` is in the `PATH` of `iperf3d`. Can you please try it again and confirm that this fix works for you?
