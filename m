From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gimp needs a more recent cairo or green fringe will appear on text
Date: Sat, 06 Aug 2022 09:16:28 +0000
Message-ID: <185385.c1207180678@nixpkgs.nixlore.dev>
In-Reply-To: <185385@nixpkgs.nixlore.dev>
References: <185385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185385#issuecomment-1207180678
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 1.18 branch [does not have a stable release](https://gitlab.freedesktop.org/cairo/cairo/-/tags) yet. We could switch to development snapshots (1.17.x) if there are more concerns. But cherry-picks will probably be enough for now.
