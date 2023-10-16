From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {,nixos/}rkvm: init
Date: Mon, 16 Oct 2023 12:09:24 +0000
Message-ID: <250792.rc1360559522@nixpkgs.nixlore.dev>
In-Reply-To: <250792.rc1360553212@nixpkgs.nixlore.dev>
References: <250792@nixpkgs.nixlore.dev> <250792.rc1360553212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250792#discussion_r1360559522
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/rkvm/default.nix b/pkgs/tools/misc/rkvm/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  meta = with lib; {
> +    description = "Virtual KVM switch for Linux machines";
> +    homepage = "https://github.com/htrefil/rkvm";
> +    changelog = "https://github.com/htrefil/rkvm/releases/tag/${version}";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ ckie ];
> +  };

I do not think so.  It has three binaries, and none of them should be the main one.
