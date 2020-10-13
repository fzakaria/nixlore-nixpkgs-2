From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: init at 0.11.0
Date: Tue, 13 Oct 2020 13:08:06 +0000
Message-ID: <99407.rc503935236@nixpkgs.nixlore.dev>
In-Reply-To: <99407.rc503575894@nixpkgs.nixlore.dev>
References: <99407@nixpkgs.nixlore.dev> <99407.rc503575894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99407#discussion_r503935236
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  ];
> +
> +  meta = with stdenv.lib; {
> +    description = "A Simple and Comprehensive Vulnerability Scanner for Containers, Suitable for CI.";
> +    longDescription = ''
> +      Trivy is a simple and comprehensive vulnerability scanner for containers and other artifacts.
> +      A software vulnerability is a glitch, flaw, or weakness present in the software or in an Operating System.
> +      Trivy detects vulnerabilities of OS packages (Alpine, RHEL, CentOS, etc.) and application dependencies (Bundler, Composer, npm, yarn, etc.).

Linux is a beast on its own. It isn't a fail-proof example of practices to be universally replicated. (I need to dig deeper on this recent change on the limit, tho.)

But I don't think it doesn't matter here. Linux is (mostly) C code. The `description` and `longDescription` are English prose. Readability is more important in this particular case, and I don't think we can assume everyone is typing on a widescreen monitor and with widescreen eyes. Not yet :)
