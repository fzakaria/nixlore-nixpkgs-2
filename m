From: "JayRovacsek" <JayRovacsek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] backgroundremover: init at 0.2.1
Date: Tue, 23 May 2023 11:55:40 +0000
Message-ID: <231950.rc1202168660@nixpkgs.nixlore.dev>
In-Reply-To: <231950.rc1195456156@nixpkgs.nixlore.dev>
References: <231950@nixpkgs.nixlore.dev> <231950.rc1195456156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231950#discussion_r1202168660
X-GitHub-Login: JayRovacsek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/backgroundremover/default.nix b/pkgs/development/python-modules/backgroundremover/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +    waitress
> +  ];
> +
> +  doCheck = false;
> +
> +  meta = with lib; {
> +    description =
> +      "BackgroundRemover is a command line tool to remove background from image and video, made by nadermx to power https://BackgroundRemoverAI.com";

Ah thanks @alyssais ! So yes it could be utilised as both a library as well as a binary, would you prefer I move it into the correct location (`top-level/all-packages.nix` for listing and `tools/graphics/backgroundremover` based off my current understanding of expected repo layout) as the initial commit or is it okay to exist as a new commit?
Further to this, I note `hsh` falls into the same category so I'll resolve for that also
