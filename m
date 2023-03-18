From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Qtile
Date: Sat, 18 Mar 2023 07:04:28 +0000
Message-ID: <221761.c1474754211@nixpkgs.nixlore.dev>
In-Reply-To: <221761@nixpkgs.nixlore.dev>
References: <221761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221761#issuecomment-1474754211
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, I didn't update the package on purpose when the latest version was released. The build failure can be fixed by bumping the wlroots derivation used by qtile to 0.16 as well but that breaks the Wayland backend at runtime. It's a bit unfortunate that i wasn't notified of the package being updated, since qtile is the only reverse dependency, so the update wasn't necessary at all.
