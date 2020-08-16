From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cri-o: add pinns path and witch to crio.conf.d config style
Date: Sun, 16 Aug 2020 10:42:20 +0000
Message-ID: <95576.rc471096606@nixpkgs.nixlore.dev>
In-Reply-To: <95576.patch.dc6b8ce3ef71@nixpkgs.nixlore.dev>
References: <95576@nixpkgs.nixlore.dev> <95576.patch.dc6b8ce3ef71@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95576#discussion_r471096606
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/cri-o.nix b/nixos/modules/virtualisation/cri-o.nix
> @@ -100,6 +100,7 @@ in
>        cgroup_manager = "systemd"
>        log_level = "${cfg.logLevel}"
>        manage_ns_lifecycle = true
> +      pinns_path = "${pkgs.cri-o}/bin/pinns"

```suggestion
      pinns_path = "${cfg.package}/bin/pinns"
```
