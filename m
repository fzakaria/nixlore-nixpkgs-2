From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnsperf: 2.5.2 -> 2.8.0
Date: Thu, 09 Dec 2021 10:45:54 +0000
Message-ID: <147688.rc765668052@nixpkgs.nixlore.dev>
In-Reply-To: <147688.patch.f7e3d421be36@nixpkgs.nixlore.dev>
References: <147688@nixpkgs.nixlore.dev> <147688.patch.f7e3d421be36@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147688#discussion_r765668052
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dnsperf/default.nix b/pkgs/tools/networking/dnsperf/default.nix
> @@ -1,51 +1,44 @@
> [...]
> -  '';
> -
>    meta = with lib; {
> -    outputsToInstall = outputs; # The man pages and docs are likely useful to most.
> -
>      description = "Tools for DNS benchmaring";
> -    homepage = "https://github.com/DNS-OARC/dnsperf";
> +    homepage = "https://www.dns-oarc.net/tools/dnsperf";

I personally find the github page more useful, in case of this project, but it's not at all important to me which will be there.
