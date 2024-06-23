From: "JohnRTitor" <JohnRTitor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] NixOS Module: Emptty Display Manager
Date: Sun, 23 Jun 2024 13:02:30 +0000
Message-ID: <224378.rc1650071143@nixpkgs.nixlore.dev>
In-Reply-To: <224378.patch.4057db044ef9@nixpkgs.nixlore.dev>
References: <224378@nixpkgs.nixlore.dev> <224378.patch.4057db044ef9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224378#discussion_r1650071143
X-GitHub-Login: JohnRTitor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/display-managers/emptty/wrapper.nix b/pkgs/applications/display-managers/emptty/wrapper.nix
> @@ -0,0 +1,47 @@
> [...]
> +
> +  meta = with lib; {
> +    description = "Dead simple CLI Display Manager on TTY";
> +    homepage = "https://github.com/tvrzna/emptty";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ the-argus ];
> +    # many undefined functions
> +    broken = stdenv.isDarwin;

This is a Linux display manager, so platforms should be only linux.
