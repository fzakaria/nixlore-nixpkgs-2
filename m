From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trivy: init at 0.11.0
Date: Mon, 12 Oct 2020 23:25:43 +0000
Message-ID: <99407.rc503582823@nixpkgs.nixlore.dev>
In-Reply-To: <99407.rc503576045@nixpkgs.nixlore.dev>
References: <99407@nixpkgs.nixlore.dev> <99407.rc503576045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99407#discussion_r503582823
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/trivy/default.nix b/pkgs/tools/admin/trivy/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  meta = with stdenv.lib; {
> +    description = "A Simple and Comprehensive Vulnerability Scanner for Containers, Suitable for CI.";
> +    longDescription = ''
> +      Trivy is a simple and comprehensive vulnerability scanner for containers and other artifacts.
> +      A software vulnerability is a glitch, flaw, or weakness present in the software or in an Operating System.
> +      Trivy detects vulnerabilities of OS packages (Alpine, RHEL, CentOS, etc.) and application dependencies (Bundler, Composer, npm, yarn, etc.).
> +    '';
> +    homepage = src.meta.homepage;

Ive also seen someone doing this but with `inherit`
