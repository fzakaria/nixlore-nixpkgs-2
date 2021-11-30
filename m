From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos-rebuild: log output to systemd journal
Date: Tue, 30 Nov 2021 00:05:23 +0000
Message-ID: <147272.rc758829521@nixpkgs.nixlore.dev>
In-Reply-To: <147272.patch.d0761b24eb28@nixpkgs.nixlore.dev>
References: <147272@nixpkgs.nixlore.dev> <147272.patch.d0761b24eb28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147272#discussion_r758829521
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/man-nixos-rebuild.xml b/nixos/doc/manual/man-nixos-rebuild.xml
> @@ -180,6 +180,8 @@
>     stop and (re)starts any system services if needed. Please note that
>     user services need to be started manually as they aren't detected
>     by the activation script at the moment.
> +
> +   output is logged to the systemd journal and can be viewed with <command>journalctl -t nixos-rebuild</command>.

"output" should probably be "Output".
