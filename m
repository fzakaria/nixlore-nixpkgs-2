From: "NeverBehave" <NeverBehave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] novnc: init at 1.3.0
Date: Wed, 05 Jan 2022 20:02:40 +0000
Message-ID: <153540.rc779102307@nixpkgs.nixlore.dev>
In-Reply-To: <153540.rc778673474@nixpkgs.nixlore.dev>
References: <153540@nixpkgs.nixlore.dev> <153540.rc778673474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153540#discussion_r779102307
X-GitHub-Login: NeverBehave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/novnc/default.nix b/pkgs/tools/admin/novnc/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "VNC client web application";
> +    homepage = "https://novnc.com";
> +    license = with licenses; [ mpl20 ofl bsd3 bsd2 mit ];
> +    maintainers = with maintainers; [ neverbehave ];
> +    platforms = [ ];

I placed in data/misc. Not sure if it is the best suited place tho
