From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Tue, 05 Jan 2021 13:02:23 +0000
Message-ID: <100402.rc551918037@nixpkgs.nixlore.dev>
In-Reply-To: <100402.patch.541566b878d5@nixpkgs.nixlore.dev>
References: <100402@nixpkgs.nixlore.dev> <100402.patch.541566b878d5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100402#discussion_r551918037
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/configuration/x-windows.xml b/nixos/doc/manual/configuration/x-windows.xml
> @@ -150,31 +150,11 @@
> [...]
> -</programlisting>
> -   You will need to reboot after enabling this driver to prevent a clash with
> -   other kernel modules.
> -  </para>
> -  <note>
> -  <para>
> -   For recent AMD GPUs you most likely want to keep either the defaults
> -   or <literal>"amdgpu"</literal> (both free).

Won't we want to document `amdgpu-pro` here :thinking: ?
