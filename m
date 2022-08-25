From: "Sohalt" <Sohalt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dd-agent: remove
Date: Thu, 25 Aug 2022 08:28:07 +0000
Message-ID: <187857.rc954662312@nixpkgs.nixlore.dev>
In-Reply-To: <187857.rc953216076@nixpkgs.nixlore.dev>
References: <187857@nixpkgs.nixlore.dev> <187857.rc953216076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187857#discussion_r954662312
X-GitHub-Login: Sohalt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/dd-agent/5.nix b/pkgs/tools/networking/dd-agent/5.nix
> @@ -1,110 +0,0 @@
> [...]
> -  src = fetchFromGitHub {
> -    owner  = "datadog";
> -    repo   = "dd-agent";
> -    rev    = version;
> -    sha256 = "1iqxvgpsqibqw3vk79158l2pnb6y4pjhjp2d6724lm5rpz4825lx";
> -  };
> -
> -  patches = [ ./40103-iostat-fix.patch ];

thanks!
