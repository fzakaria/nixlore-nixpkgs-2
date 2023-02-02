From: "michaelshmitty" <michaelshmitty@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] anuko-time-tracker: init at 1.22.19.5806
Date: Thu, 02 Feb 2023 18:30:35 +0000
Message-ID: <214063.rc1094924919@nixpkgs.nixlore.dev>
In-Reply-To: <214063.rc1094506069@nixpkgs.nixlore.dev>
References: <214063@nixpkgs.nixlore.dev> <214063.rc1094506069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214063#discussion_r1094924919
X-GitHub-Login: michaelshmitty
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/web-apps/anuko/default.nix b/pkgs/servers/web-apps/anuko/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +    cp -R * $out/
> +  '';
> +
> +  meta = with lib; {
> +    description = "Simple, easy to use, open source time tracking system";
> +    homepage = "https://github.com/anuko/timetracker/";
> +    license = licenses.sspl;
> +    maintainers = with maintainers; [ michaelshmitty ];

@Janik-Haag I'll fix it, thanks for the feedback! I'm using existing packages in nixpkgs as a base, but it's hard to know what I'm copying over is good to begin with :).
If there are more places where these kind of discouragements are documented, please let me know!
