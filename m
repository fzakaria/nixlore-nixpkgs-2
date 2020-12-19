From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.phonon-backend-gstreamer: add missing deps
Date: Sat, 19 Dec 2020 14:02:23 +0000
Message-ID: <107193.c748478828@nixpkgs.nixlore.dev>
In-Reply-To: <107193@nixpkgs.nixlore.dev>
References: <107193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107193#issuecomment-748478828
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are these actual errors? CMake sometimes complains about missing pkg-config dependencies, even though they would not actually be needed unless linking statically.
