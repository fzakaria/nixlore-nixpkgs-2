From: "amarshall" <amarshall@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Insufficient identifier for ruby
Date: Thu, 03 Aug 2023 16:55:51 +0000
Message-ID: <160103.c1664323264@nixpkgs.nixlore.dev>
In-Reply-To: <160103@nixpkgs.nixlore.dev>
References: <160103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160103#issuecomment-1664323264
X-GitHub-Login: amarshall
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not stale, this still occurs as a broad problem. What I’m seeing is when using `bundlerEnv` where gems with the same input drv may have `./…/extensions/x86_64-darwin-21` or `./…/extensions/x86_64-darwin-22` etc. depending on the build host. I think we really need to be able to make the platform “version” part of the drv input, but I’ve no idea how to do that and not really sure if Nix exposes that at all.
