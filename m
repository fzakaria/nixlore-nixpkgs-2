From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: podman: confusing reference to podman-mac-helper
Date: Tue, 06 Dec 2022 22:41:54 +0000
Message-ID: <204874.c1340110166@nixpkgs.nixlore.dev>
In-Reply-To: <204874@nixpkgs.nixlore.dev>
References: <204874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/204874#issuecomment-1340110166
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but it seems like it would make things worse

How would it make things worse? I think we should probably add `podman-mac-helper` to the output and let a user choose whether to use a nix-darwin module (which I think is better but may not fit everyones workflow) or the builtin helper?

I don't have a darwin machine to test this on right now but would happily accept a PR adding the mac helper util (and make the wrapper aware of it too).
