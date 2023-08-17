From: "JakeStanger" <JakeStanger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Thu, 17 Aug 2023 22:25:08 +0000
Message-ID: <241277.rc1297806589@nixpkgs.nixlore.dev>
In-Reply-To: <241277@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#discussion_r1297806589
X-GitHub-Login: JakeStanger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/ironbar/default.nix b/pkgs/applications/misc/ironbar/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  '';
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/JakeStanger/ironbar";
> +    description = "Customizable gtk-layer-shell wlroots/sway bar written in Rust";
> +    license = licenses.mit;
> +    platforms = platforms.linux;
> +    maintainers = with maintainers; [ yavko donovanglover ];

I am in the [maintainers list](https://github.com/NixOS/nixpkgs/blob/ef8288935ba859fc3b30632fa6e04705f81b9c2a/maintainers/maintainer-list.nix#L7580) already as `jakestanger` if you want to add me as a 3rd member. I won't be able to be a "full" maintainer like you guys, but I'll be happy to have my name in the list and help out wherever I can.
