From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/podman-dnsname: init
Date: Mon, 31 May 2021 07:58:01 +0000
Message-ID: <124589.rc642291564@nixpkgs.nixlore.dev>
In-Reply-To: <124589.rc642002015@nixpkgs.nixlore.dev>
References: <124589@nixpkgs.nixlore.dev> <124589.rc642002015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124589#discussion_r642291564
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/podman-dnsname.nix b/nixos/modules/virtualisation/podman-dnsname.nix
> @@ -0,0 +1,46 @@
> [...]
> +    ;
> +
> +  cfg = config.virtualisation.podman.dnsname;
> +
> +in
> +{
> +  options = {
> +    virtualisation.podman.dnsname = {

Done.
