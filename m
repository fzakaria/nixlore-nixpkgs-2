From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 2x import slowdown in latest derivation of Python for macOS with nixpkgs-unstable
Date: Sat, 17 Apr 2021 22:47:43 +0000
Message-ID: <118810.c821897951@nixpkgs.nixlore.dev>
In-Reply-To: <118810@nixpkgs.nixlore.dev>
References: <118810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118810#issuecomment-821897951
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just passing by here, but it looks like @layday is running darwin, and that the optimization were not applied anyway, if I read https://github.com/NixOS/nixpkgs/commit/9d03ff52229f36ff4b4e9d0ee2db4a46b90512bb#diff-752dca48f3873cc89d448225abb8d9b16d023c01fef41d32f348a410b8ef0a31L41 correctly.

Could it be something else?
