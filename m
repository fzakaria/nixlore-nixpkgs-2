From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: plover.dev: broken in nixos-unstable (master)
Date: Wed, 16 Sep 2020 13:54:28 +0000
Message-ID: <98069.c693421469@nixpkgs.nixlore.dev>
In-Reply-To: <98069@nixpkgs.nixlore.dev>
References: <98069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98069#issuecomment-693421469
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a failure to wrap the application correctly. Does it depend on `wrapQtAppsHook`?
