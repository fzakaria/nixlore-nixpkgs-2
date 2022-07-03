From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sbcl: 2.2.4 -> 2.2.6
Date: Sun, 03 Jul 2022 18:30:20 +0000
Message-ID: <179949.c1173149754@nixpkgs.nixlore.dev>
In-Reply-To: <179949@nixpkgs.nixlore.dev>
References: <179949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179949#issuecomment-1173149754
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed the build on aarch64-linux.  I've tested it on Darwin, so I'm not sure why it fails on ofborg.
@GrahamcOfBorg build sbcl
@GrahamcOfBorg build lispPackages
