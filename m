From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stacktile: init at 1.0.0
Date: Fri, 20 Jan 2023 15:02:45 +0000
Message-ID: <211650.rc1082671400@nixpkgs.nixlore.dev>
In-Reply-To: <211650.patch.a56e7d85815d@nixpkgs.nixlore.dev>
References: <211650@nixpkgs.nixlore.dev> <211650.patch.a56e7d85815d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211650#discussion_r1082671400
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/stacktile/default.nix b/pkgs/applications/misc/stacktile/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  makeFlags = [
> +    "DESTDIR=${placeholder "out"}"
> +  ];
> +
> +  meta = with lib; {
> +    homepage = "https://sr.ht/~leon_plickat/stacktile";
> +    description = "A layout generator for river Wayland compositor.";

According to https://nixos.org/manual/nixpkgs/unstable/#var-meta-description descriptions shouldn't include a period in the end.
