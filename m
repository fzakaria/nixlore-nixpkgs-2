From: "drupol" <drupol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] himalaya: 0.7.3 -> 0.8.0
Date: Tue, 06 Jun 2023 15:13:21 +0000
Message-ID: <235855.rc1219835246@nixpkgs.nixlore.dev>
In-Reply-To: <235855.patch.be53021199db@nixpkgs.nixlore.dev>
References: <235855@nixpkgs.nixlore.dev> <235855.patch.be53021199db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235855#discussion_r1219835246
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -5,47 +5,31 @@
> [...]
> +  version = "0.8.0";
>  
>    src = fetchFromGitHub {
>      owner = "soywod";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "HmH4qL70ii8rS8OeUnUxsy9/wMx+f2SBd1AyRqlfKfc=";
> +    sha256 = "kK/F3Geiuz0CgGSE0sCOfSZjg9gEPLyUEilzb+SdIM8=";

Replace `sha256` with `hash`
