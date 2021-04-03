From: "sumnerevans" <sumnerevans@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openring: init at f13edb5d
Date: Sat, 03 Apr 2021 21:38:14 +0000
Message-ID: <118414.rc606713495@nixpkgs.nixlore.dev>
In-Reply-To: <118414.rc606690549@nixpkgs.nixlore.dev>
References: <118414@nixpkgs.nixlore.dev> <118414.rc606690549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118414#discussion_r606713495
X-GitHub-Login: sumnerevans
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/openring/default.nix b/pkgs/applications/misc/openring/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  vendorSha256 = "sha256-BbBTmkGyLrIWphXC+dBaHaVzHuXRZ+4N/Jt2k3nF7Z4=";
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description = "A webring for static site generators";
> +    homepage = "https://git.sr.ht/~sircmpwn/openring";
> +    license = licenses.gpl3;

The maintainer clarified that it is `gpl3Only`. https://lists.sr.ht/~sircmpwn/public-inbox/%3C20210403182413.g64oc5alrgkbkmeh%40coruscant%3E#%3CCAEDVDIBZ5PX.1YXHCZQG995MC@taiga%3E
