From: "toastal" <toastal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] himalaya: 0.7.1 -> 0.7.3
Date: Mon, 01 May 2023 17:41:03 +0000
Message-ID: <229320.rc1181749410@nixpkgs.nixlore.dev>
In-Reply-To: <229320.patch.29ab2ff6bbfd@nixpkgs.nixlore.dev>
References: <229320@nixpkgs.nixlore.dev> <229320.patch.29ab2ff6bbfd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229320#discussion_r1181749410
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mailreaders/himalaya/default.nix b/pkgs/applications/networking/mailreaders/himalaya/default.nix
> @@ -10,37 +10,45 @@
> [...]
> +  version = "0.7.3";
>  
>    src = fetchFromGitHub {
>      owner = "soywod";
>      repo = pname;
>      rev = "v${version}";
> -    sha256 = "sha256-yAfNH9LSXlS/Hzi5kAuur5BX2vITMucprDzxhlV8RiY=";
> +    sha256 = "sha256-HmH4qL70ii8rS8OeUnUxsy9/wMx+f2SBd1AyRqlfKfc=";

Minor, _minor_ nit: this could be `"HmH4qL70ii8rS8OeUnUxsy9/wMx+f2SBd1AyRqlfKfc=";` the leading `sha256-` is redundant.
