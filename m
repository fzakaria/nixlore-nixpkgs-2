From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vmware-horizon-client: init at 2006
Date: Wed, 07 Oct 2020 22:03:18 +0000
Message-ID: <96849.rc501335677@nixpkgs.nixlore.dev>
In-Reply-To: <96849.patch.365368035c18@nixpkgs.nixlore.dev>
References: <96849@nixpkgs.nixlore.dev> <96849.patch.365368035c18@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96849#discussion_r501335677
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/remote/vmware-horizon-client/default.nix b/pkgs/applications/networking/remote/vmware-horizon-client/default.nix
> @@ -0,0 +1,69 @@
> [...]
> +    '';
> +  };
> +
> +  desktopItem = makeDesktopItem {
> +    name = "vmware-view";
> +    desktopName = "VMware Horizon Client";
> +    icon = "${vmwareHorizonClientFiles}/share/icons/vmware-view.png";
> +    exec = "vmware-view %u";

I think this should be an absolute path.
