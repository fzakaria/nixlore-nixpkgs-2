From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules: Split recursive mkdir with permissions
Date: Mon, 15 Jan 2024 19:34:15 +0000
Message-ID: <236744.c1892684533@nixpkgs.nixlore.dev>
In-Reply-To: <236744@nixpkgs.nixlore.dev>
References: <236744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236744#issuecomment-1892684533
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But unless you're running an impermanence setup, `/bin` will most probably already exist on your root filesystem, and so the activation script will fail without `-p`, won't it?

Oh I see, I must've implicitly assumed this script would only ever run once per system. If that's not the case, absolutely. Changed, and thanks!
