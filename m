From: "LAURAilway" <LAURAilway@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] harsh: init at 0.8.28
Date: Sat, 26 Aug 2023 21:40:09 +0000
Message-ID: <251521.rc1306568725@nixpkgs.nixlore.dev>
In-Reply-To: <251521.rc1306555343@nixpkgs.nixlore.dev>
References: <251521@nixpkgs.nixlore.dev> <251521.rc1306555343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251521#discussion_r1306568725
X-GitHub-Login: LAURAilway
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/harsh/default.nix b/pkgs/applications/misc/harsh/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +    cp harsh $out/bin/
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/wakatara/harsh";
> +    description = "CLI habit tracking for geeks";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ ];

Done
