From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deadd-notification-center: 1.7.2 -> 1.7.3
Date: Tue, 19 Jan 2021 18:20:07 +0000
Message-ID: <109901.rc560388148@nixpkgs.nixlore.dev>
In-Reply-To: <109901.patch.90872de6c4f0@nixpkgs.nixlore.dev>
References: <109901@nixpkgs.nixlore.dev> <109901.patch.90872de6c4f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109901#discussion_r560388148
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/deadd-notification-center/default.nix b/pkgs/applications/misc/deadd-notification-center/default.nix
> @@ -1,44 +1,49 @@
> [...]
> -  inherit version;
>    pname = "deadd-notification-center";
> -
> -  src = fetchurl {
> -    url = "https://github.com/phuhl/linux_notification_center/releases/download/${version}/${pname}";
> -    sha256 = "13f15slkjiw2n5dnqj13dprhqm3nf1k11jqaqda379yhgygyp9zm";
> +  version = "1.7.3";
> +in

Can you remove this let in? It is not really required here.
