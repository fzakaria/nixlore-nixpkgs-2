From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsduck: init at 3.31-2761
Date: Fri, 16 Sep 2022 14:00:01 +0000
Message-ID: <190692.rc973057749@nixpkgs.nixlore.dev>
In-Reply-To: <190692.rc967843275@nixpkgs.nixlore.dev>
References: <190692@nixpkgs.nixlore.dev> <190692.rc967843275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190692#discussion_r973057749
X-GitHub-Login: SuperSandro2000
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

ofborg can't build it and then hydra can't either https://logs.nix.ci/?key=nixos/nixpkgs.190692&attempt_id=e3b6cd39-2563-4145-a705-9d00cb2bf626
