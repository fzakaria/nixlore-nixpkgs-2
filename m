From: "Skallwar" <Skallwar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: photoview
Date: Sun, 19 Feb 2023 22:28:04 +0000
Message-ID: <217236.c1436114636@nixpkgs.nixlore.dev>
In-Reply-To: <217236@nixpkgs.nixlore.dev>
References: <217236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217236#issuecomment-1436114636
X-GitHub-Login: Skallwar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to packaged it myself here: https://gist.github.com/Skallwar/e68c10b4380e6d01a99636d3cc9e55ac

The go part is working but I had some trouble for the `ui` part. I tried using node2nix and it work with this patch: https://gist.github.com/Skallwar/a3c0013d6fd89b62f0951dccf7fca43d
But I failed to integrate this to nixpkgs because I didn't understood how to apply the patch.
