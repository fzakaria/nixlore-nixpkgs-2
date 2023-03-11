From: "uninsane" <uninsane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hase: init at unstable-2020-10-06
Date: Sat, 11 Mar 2023 20:40:54 +0000
Message-ID: <220664.rc1133145217@nixpkgs.nixlore.dev>
In-Reply-To: <220664.rc1133116686@nixpkgs.nixlore.dev>
References: <220664@nixpkgs.nixlore.dev> <220664.rc1133116686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220664#discussion_r1133145217
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/hase/default.nix b/pkgs/games/hase/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    description = "Hase is an open source gravity based artillery shooter. It is similar to Worms, Hedgewars or artillery, but the gravity force and direction depends on the mass nearby. It is optimized for mobile game consoles like the GP2X, Open Pandora or GCW Zero";
> +    homepage = "http://ziz.gp2x.de/hase/";
> +    license = licenses.gpl3;
> +    maintainers = with maintainers; [ colinsane ];
> +    platforms = platforms.linux;

for the license (gpl3 -> gpl3Plus): i was going off <https://github.com/theZiz/hase/blob/master/LICENSE>.

it doesn't make any mention of gpl3Only v.s. gpl3Plus, and i'm not knowledgeable enough to know which one is appropriate. i'll apply this suggestion though -- i guess when a GPL3 license doesn't explicitly say otherwise, GPL3+ is assumed?
