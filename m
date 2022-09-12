From: "siriobalmelli" <siriobalmelli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsduck: init at 3.31-2761
Date: Mon, 12 Sep 2022 15:19:02 +0000
Message-ID: <190692.rc968552422@nixpkgs.nixlore.dev>
In-Reply-To: <190692.rc967843275@nixpkgs.nixlore.dev>
References: <190692@nixpkgs.nixlore.dev> <190692.rc967843275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190692#discussion_r968552422
X-GitHub-Login: siriobalmelli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -0,0 +1,83 @@
> [...]
> +  ];
> +
> +  meta = with lib; {
> +    description = "The MPEG Transport Stream Toolkit";
> +    homepage    = "https://github.com/tsduck/tsduck";
> +    license     = licenses.bsd2;
> +    maintainers = with maintainers; [ siriobalmelli ];
> +    platforms   = platforms.all;

I am building and running just fine on Darwin, without xcode even installed.

What build issues are you seeing that would prompt to mark it broken?
