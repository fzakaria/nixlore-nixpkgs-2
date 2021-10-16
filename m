From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Netfilter packages/updates
Date: Sat, 16 Oct 2021 17:48:47 +0000
Message-ID: <140994.rc730292640@nixpkgs.nixlore.dev>
In-Reply-To: <140994.patch.76bdd515c471@nixpkgs.nixlore.dev>
References: <140994@nixpkgs.nixlore.dev> <140994.patch.76bdd515c471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140994#discussion_r730292640
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ulogd/default.nix b/pkgs/os-specific/linux/ulogd/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  meta = with lib; {
> +    description = "A userspace logging daemon for netfilter/iptables related logging";
> +    homepage = "https://www.netfilter.org/projects/ulogd/index.html";
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ thomassdk ];
> +    license = licenses.gpl2;
> +    downloadPage = "https://www.netfilter.org/projects/ulogd/files/";
> +    updateWalker = true;

```suggestion
```
