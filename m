From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cordless: init at 2020-08-30
Date: Thu, 03 Sep 2020 21:58:35 +0000
Message-ID: <96940.rc483276056@nixpkgs.nixlore.dev>
In-Reply-To: <96940.rc483270935@nixpkgs.nixlore.dev>
References: <96940@nixpkgs.nixlore.dev> <96940.rc483270935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96940#discussion_r483276056
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/instant-messengers/cordless/default.nix b/pkgs/applications/networking/instant-messengers/cordless/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  subPackages = [ "." ];
> +
> +  vendorSha256 = "sha256-01I7GrZkaskuz20kVK2YwqvP7ViPMlQ3BFaoLHwgvOE=";
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/Bios-Marcel/cordless";
> +    description = "The Discord terminal client you never knew you wanted.";

haha, I thought about changing it. For the record that is their GitHub repo tag line and not my editorializing :P. I'll switch it.
