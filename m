From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tsduck: init at 3.31-2761
Date: Sun, 11 Sep 2022 03:02:24 +0000
Message-ID: <190692.rc967746770@nixpkgs.nixlore.dev>
In-Reply-To: <190692.patch.25d00141a812@nixpkgs.nixlore.dev>
References: <190692@nixpkgs.nixlore.dev> <190692.patch.25d00141a812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190692#discussion_r967746770
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/video/tsduck/default.nix b/pkgs/tools/video/tsduck/default.nix
> @@ -0,0 +1,54 @@
> [...]
> +    "NODEKTEC=1"
> +    "NOHIDES=1"
> +    "NOPCSC=1"
> +    "NORIST=1"
> +    "NOVATEK=1"
> +  ] ++ installFlags;
> +
> +  doCheck = false;  # calls out to https://tsduck.io/download/test/...

That seems to be the case for 4 tests out of a large suite. Could you disable those tests instead?
