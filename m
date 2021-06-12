From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] polkit: 0.118 -> 0.119
Date: Sat, 12 Jun 2021 16:32:58 +0000
Message-ID: <126688.c860077015@nixpkgs.nixlore.dev>
In-Reply-To: <126688@nixpkgs.nixlore.dev>
References: <126688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126688#issuecomment-860077015
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes: https://gitlab.freedesktop.org/polkit/polkit/-/commit/2e5348bf4eb0ef984db32f7f96ec6722d441c6ca

Meson is now supported so we might want to switch to that. (Will need a patch in lieu of `installFlags`.)

Should likely target staging branch since it causes a mass rebuild.
