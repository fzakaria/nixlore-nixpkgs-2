From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wlrctl: init at 0.2.1
Date: Fri, 04 Jun 2021 07:39:14 +0000
Message-ID: <125579.rc645358812@nixpkgs.nixlore.dev>
In-Reply-To: <125579.patch.044053e28c51@nixpkgs.nixlore.dev>
References: <125579@nixpkgs.nixlore.dev> <125579.patch.044053e28c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125579#discussion_r645358812
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/wayland/wlrctl/default.nix b/pkgs/tools/wayland/wlrctl/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  buildInputs = [ libxkbcommon wayland ];
> +
> +  meta = with lib; {
> +    description = "Command line utility for miscellaneous wlroots Wayland extensions";
> +    homepage = "https://git.sr.ht/~brocellous/wlrctl";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ puffnfresh artturin ];
> +    platforms = platforms.linux;

Wayland also runs on other unix operating systems
