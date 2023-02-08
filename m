From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: heroic: GStreamer fails under Heroic with Wine-GE
Date: Wed, 08 Feb 2023 04:56:22 +0000
Message-ID: <215213.c1422013146@nixpkgs.nixlore.dev>
In-Reply-To: <215213@nixpkgs.nixlore.dev>
References: <215213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/215213#issuecomment-1422013146
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSamus At least for 64-bit games, the problem was missing GStreamer dependencies in the FHS environment.  I don't know of any 32-bit game in my collection suitable for testing that the resolves the issue you described in #207641 with 32-bit games.
