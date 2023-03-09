From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pipewire 0.3.67 + big module cleanup
Date: Thu, 09 Mar 2023 18:13:38 +0000
Message-ID: <220332.rc1131419937@nixpkgs.nixlore.dev>
In-Reply-To: <220332.rc1131012509@nixpkgs.nixlore.dev>
References: <220332@nixpkgs.nixlore.dev> <220332.rc1131012509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220332#discussion_r1131419937
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -144,6 +144,9 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - conntrack helper autodetection has been removed from kernels 6.0 and up upstream, and an assertion was added to ensure things don't silently stop working. Migrate your configuration to assign helpers explicitly or use an older LTS kernel branch as a temporary workaround.
>  
> +- The `services.pipewire.config` options have been removed, as they have basically never worked correctly. All behavior defined by the default configuration can be overridden with drop-in files as necessary.

Given that there's [a whole wiki page dedicated to tweaking `services.pipewire.config`](https://nixos.wiki/wiki/PipeWire), I think going into detail is warranted.
