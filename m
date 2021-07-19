From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] RFC: nixos: stop defaulting to group "nogroup" for users
Date: Mon, 19 Jul 2021 20:38:39 +0000
Message-ID: <130649.c882843836@nixpkgs.nixlore.dev>
In-Reply-To: <130649@nixpkgs.nixlore.dev>
References: <130649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130649#issuecomment-882843836
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This will need, potentially a lot, of module fixes for at least nixpkgs internal modules to evaluate. Not to mention external modules and configs. E.g. even the nixos simple test does not evaluate, with:
```
error: The option `users.users.polkituser.group' is used but not defined.
```
