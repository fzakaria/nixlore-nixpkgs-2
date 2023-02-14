From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [22.11] openssh/openssh_hpn: Fix CVE-2023-25136
Date: Tue, 14 Feb 2023 11:30:41 +0000
Message-ID: <216176.rc1105675693@nixpkgs.nixlore.dev>
In-Reply-To: <216176.rc1105674498@nixpkgs.nixlore.dev>
References: <216176@nixpkgs.nixlore.dev> <216176.rc1105674498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216176#discussion_r1105675693
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/openssh/default.nix b/pkgs/tools/networking/openssh/default.nix
> @@ -66,5 +82,6 @@ in
>      ];
>  
>      extraNativeBuildInputs = [ autoreconfHook ];
> +    extraMeta.knownVulnerabilities = [ "CVE-2023-25136" ];

Alright, I will kill the package with the next real vulnerability
