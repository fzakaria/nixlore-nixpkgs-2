From: "the-argus" <the-argus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] [rose-pine-gtk] unstable-2021-02-22 -> unstable-2022-09-01 (new variants)
Date: Wed, 11 Jan 2023 17:28:36 +0000
Message-ID: <208903.c1379237265@nixpkgs.nixlore.dev>
In-Reply-To: <208903@nixpkgs.nixlore.dev>
References: <208903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208903#issuecomment-1379237265
X-GitHub-Login: the-argus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@adamcstephens if you do everything in one package, then users have to inspect the files in their /run/current-system/sw/share/themes in order to figure out what GTK theme name to use. In this case I've named everything ``rose-pine``.

Also, users might not know that the dawn and moon variants are available. I think its nice to do ``nix search nixpkgs gtk theme`` and to see everything that's available to you that way.
