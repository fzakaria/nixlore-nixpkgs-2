From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/doc: dedocbookify
Date: Tue, 13 Jun 2023 14:46:40 +0000
Message-ID: <237557.rc1228253737@nixpkgs.nixlore.dev>
In-Reply-To: <237557.patch.0997ae1903b0@nixpkgs.nixlore.dev>
References: <237557@nixpkgs.nixlore.dev> <237557.patch.0997ae1903b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237557#discussion_r1228253737
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2311.section.md b/nixos/doc/manual/release-notes/rl-2311.section.md
> @@ -44,4 +44,6 @@
>  
>  - A new option was added to the virtualisation module that enables specifying explicitly named network interfaces in QEMU VMs. The existing `virtualisation.vlans` is still supported for cases where the name of the network interface is irrelevant.
>  
> +- DocBook option documentation is no longer supported, all module documentation must now use markdown.

```suggestion
- DocBook option documentation is no longer supported, all module documentation now uses markdown.
```

Otherwise this sounds negative, like another restriction. But actually this is a good thing.
