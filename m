From: "haslersn" <haslersn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] virtctl: init at 0.52.0
Date: Fri, 06 May 2022 16:52:55 +0000
Message-ID: <171734.rc867007645@nixpkgs.nixlore.dev>
In-Reply-To: <171734.rc867002801@nixpkgs.nixlore.dev>
References: <171734@nixpkgs.nixlore.dev> <171734.rc867002801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171734#discussion_r867007645
X-GitHub-Login: haslersn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/kubevirt/virtctl.nix b/pkgs/tools/virtualization/kubevirt/virtctl.nix
> @@ -0,0 +1,47 @@
> +{ buildGo117Module
> +, fetchFromGitHub
> +, lib
> +, testers
> +, virtctl
> +}:
> +
> +buildGo117Module rec {

I thought `buildGoModule` defaults to Go 1.16. But apparently now it's 1.17. Was this changed recently?

I applied your suggestion.
