From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] podman: add nvidia runtime support
Date: Thu, 07 Jan 2021 20:38:00 +0000
Message-ID: <108547.rc553574793@nixpkgs.nixlore.dev>
In-Reply-To: <108547.patch.df43c0f9da1a@nixpkgs.nixlore.dev>
References: <108547@nixpkgs.nixlore.dev> <108547.patch.df43c0f9da1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108547#discussion_r553574793
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/virtualization/nvidia-docker/podman-config.toml b/pkgs/applications/virtualization/nvidia-docker/podman-config.toml
> @@ -0,0 +1,13 @@
> [...]
> +#path = "/usr/bin/nvidia-container-cli"
> +environment = []
> +#debug = "/var/log/nvidia-container-runtime-hook.log"
> +ldcache = "/tmp/ld.so.cache"
> +load-kmods = true
> +no-cgroups = true
> +#user = "root:video"
> +ldconfig = "@@glibcbin@/bin/ldconfig"

Zwei @? Is this correct?
