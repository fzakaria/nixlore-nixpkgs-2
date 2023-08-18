From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ironbar: init at 0.13.0
Date: Fri, 18 Aug 2023 03:25:44 +0000
Message-ID: <241277.rc1297947514@nixpkgs.nixlore.dev>
In-Reply-To: <241277.rc1297806589@nixpkgs.nixlore.dev>
References: <241277@nixpkgs.nixlore.dev> <241277.rc1297806589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241277#discussion_r1297947514
X-GitHub-Login: donovanglover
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

Done
