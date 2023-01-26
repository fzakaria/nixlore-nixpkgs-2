From: "pzant" <pzant@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: win-virtio erased
Date: Thu, 26 Jan 2023 16:26:25 +0000
Message-ID: <211106.c1405266518@nixpkgs.nixlore.dev>
In-Reply-To: <211106@nixpkgs.nixlore.dev>
References: <211106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211106#issuecomment-1405266518
X-GitHub-Login: pzant
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What was the path and how did you set it?

/nix/store/_hash_-win-virtio-0.1.196-1
> Only things that are (transitively) depended on by a path with a gc-root on it (such as things in your system closure) will be preserved by garbage collecion.

The packages is in the systemPackages of config file, is this not enough?
If install the package with nix-env -iA by user then the package is not erased.
