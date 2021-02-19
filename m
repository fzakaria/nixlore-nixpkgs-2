From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] claws-mail{,-gtk3}: refactor and merge
Date: Fri, 19 Feb 2021 14:42:49 +0000
Message-ID: <113663.rc579234679@nixpkgs.nixlore.dev>
In-Reply-To: <113663.rc579052411@nixpkgs.nixlore.dev>
References: <113663@nixpkgs.nixlore.dev> <113663.rc579052411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113663#discussion_r579234679
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/claws-mail/default.nix b/pkgs/applications/networking/mailreaders/claws-mail/default.nix
> @@ -1,104 +1,167 @@
> [...]
> +    rev = version;
> +    sha256 = "0l4f8q11iyj8pi120lrapgq51k5j64xf0jlczkzbm99rym752ch5";
>    };
>  
> -  outputs = [ "out" "dev" ];
> +  # The corresponding commit in the gtk3 branch.
> +  gtk3src = {
> +    rev = "3.99.0";

I only chose that rev, because it's already on master since 2341270330ca96f420fd33a8bf2b42f0a34a463c 

Switching the version for `-gtk3` is probably not a bad idea, yes.
