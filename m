From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-browser: init at 12.0.4
Date: Thu, 13 Apr 2023 00:33:47 +0000
Message-ID: <225322.rc1164802840@nixpkgs.nixlore.dev>
In-Reply-To: <225322.patch.b44a299381f3@nixpkgs.nixlore.dev>
References: <225322@nixpkgs.nixlore.dev> <225322.patch.b44a299381f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225322#discussion_r1164802840
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/browsers/mullvad-browser/default.nix b/pkgs/applications/networking/browsers/mullvad-browser/default.nix
> @@ -0,0 +1,224 @@
> [...]
> +    changelog = "https://github.com/mullvad/mullvad-browser/releases";
> +    platforms = attrNames srcs;
> +    maintainers = with maintainers; [ felschr ];
> +    mainProgram = "mullvad-browser";
> +    # MPL2.0+, GPL+, &c.  While it's not entirely clear whether
> +    # the compound is "libre" in a strict sense (some components place certain
> +    # restrictions on redistribution), it's free enough for our purposes.
> +    license = licenses.free;

We have explicit licenses listed, do they should be added here, too.
