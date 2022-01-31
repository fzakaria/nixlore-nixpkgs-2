From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sqlite-interactive: drop in favor of enabling readline support by default
Date: Mon, 31 Jan 2022 15:54:26 +0000
Message-ID: <157506.r868057181@nixpkgs.nixlore.dev>
In-Reply-To: <157506@nixpkgs.nixlore.dev>
References: <157506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157506#pullrequestreview-868057181
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

runtime closure is mostly the same.

```
[07:53:04] jon@nixos ~/projects/nixpkgs (sqlite)
$ nix path-info -Sh ./result
/nix/store/j76gi2impz06zxag1yg0iphmp962jgvl-sqlite-3.37.2	  33.1M
[07:53:27] jon@nixos ~/projects/nixpkgs (master)
$ nix path-info -Sh ./result
/nix/store/jpxih0drz1sg55wl0mj8g3ngnksj163z-sqlite-3.37.2	  33.1M
```

Reviewed-by: jonringer <jonringer@users.noreply.github.com>
