From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Tue, 02 Feb 2021 13:34:28 +0000
Message-ID: <111551.rc568603984@nixpkgs.nixlore.dev>
In-Reply-To: <111551.patch.e3d705e60162@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev> <111551.patch.e3d705e60162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#discussion_r568603984
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -159,21 +158,14 @@
>   <simplesect xml:id="sec-x11--graphics-cards-amd">
>    <title>Proprietary AMD drivers</title>
>    <para>
> -   AMD provides a proprietary driver for its graphics cards that has better 3D
> -   performance than the X.org drivers. It is not enabled by default because
> -   it’s not free software. You can enable it as follows:
> +   AMD provides a proprietary driver for its graphics cards that is not
> +   enabled by default because it’s not free software.

AMD provides a proprietary driver for its graphics cards that is not enabled by default because it’s not Free Software and also it is often broken and doesn't necessary offer more features or performance. If you want to use it anyway you need to explicitly set it as:
