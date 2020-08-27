From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mblaze: fix mcom to use file utility.
Date: Thu, 27 Aug 2020 10:04:41 +0000
Message-ID: <94881.rc478303975@nixpkgs.nixlore.dev>
In-Reply-To: <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
References: <94881@nixpkgs.nixlore.dev> <94881.patch.1e777e5ef02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94881#discussion_r478303975
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/mblaze/default.nix b/pkgs/applications/networking/mailreaders/mblaze/default.nix
> @@ -1,31 +1,54 @@
> [...]
> -    })
> -  ];
> +  # patches = [
> +  #   (fetchpatch {
> +  #     url = "https://github.com/leahneukirchen/mblaze/commit/53151f4f890f302291eb8d3375dec4f8ecb66ed7.patch";
> +  #     sha256 = "1mcyrh053iiyzdhgm09g5h3a77np496whnc7jr4agpk1nkbcpfxc";
> +  #   })
> +  # ];

This should be deleted rather than commented out.
