From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] MIDIVisualizer: init at 5.1
Date: Mon, 03 Aug 2020 21:20:46 +0000
Message-ID: <93944.rc464668511@nixpkgs.nixlore.dev>
In-Reply-To: <93944.patch.c33b26ff59ca@nixpkgs.nixlore.dev>
References: <93944@nixpkgs.nixlore.dev> <93944.patch.c33b26ff59ca@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93944#discussion_r464668511
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/midi-visualizer/default.nix b/pkgs/applications/audio/midi-visualizer/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "kosua20";
> +    repo = pname;
> +    rev = "v${version}";
> +    sha256 = "1fjlfa0qjpnjxl3bx5cq3dkswv9wihxmgfpkjijqp7kvf3q127rq";
> +  };
> +
> +  nativeBuildInputs = [ cmake pkgconfig makeWrapper];

Please use ``pkg-config``. This is an alias.
