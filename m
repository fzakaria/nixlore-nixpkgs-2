From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 01 Feb 2021 13:51:15 +0000
Message-ID: <111551.rc567839587@nixpkgs.nixlore.dev>
In-Reply-To: <111551.patch.e3d705e60162@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev> <111551.patch.e3d705e60162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#discussion_r567839587
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -150,31 +150,11 @@
> [...]
> -  </para>
> -  <note>
> -  <para>
> -   For recent AMD GPUs you most likely want to keep either the defaults
> -   or <literal>"amdgpu"</literal> (both free).
> -  </para>
> -  </note>
> - </simplesect>

I think we should document `amdgpu-pro` here instead, but we can remove the `AMD provides a proprietary driver for its graphics cards that has better 3D performance than the X.org drivers. It is not enabled by default because it’s not free software.` to `AMD provides a proprietary driver for its graphics cards that is not enabled by default because it’s not free software.` Also you can remove the whole `For recent AMD GPUs you most likely want to keep either the defaults or <literal>"amdgpu"</literal> (both free)`.
