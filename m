From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pulseaudio: add hsphfpd support
Date: Tue, 10 Nov 2020 21:44:00 +0000
Message-ID: <103225.c724984834@nixpkgs.nixlore.dev>
In-Reply-To: <103225@nixpkgs.nixlore.dev>
References: <103225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103225#issuecomment-724984834
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just to give enough context: Pali's branch has added stuff to `src/modules/bluetooth` ([0]), which is what I thought `pulseaudio-modules-bt` referred to (because I tried this PR and couldn't get the FastStream support to work). Now I see that `pulseaudio-modules-bt` is an out-of-tree thing and does not refer to `src/modules/bluetooth`, apologies for the confusion! 

[0] https://gitlab.freedesktop.org/pali/pulseaudio/-/commit/3f3d3a0fb2e4b2ce0068917e3bf4a02612660f67#e8b038a9eb97cdbaef81f7f8ecd437ac1209d48e
