From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] radicle-upstream: init at 0.1.5
Date: Tue, 08 Dec 2020 18:36:05 +0000
Message-ID: <105674.c740827719@nixpkgs.nixlore.dev>
In-Reply-To: <105674@nixpkgs.nixlore.dev>
References: <105674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105674#issuecomment-740827719
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I gave a stab at packaging Radicle from source but it's currently not possible because it uses unstable rust features. I have my branch here: https://github.com/adisbladis/nixpkgs/tree/radicle-src.

We should nudge upstream to stop using unstable features and make it possible to compile Radicle with a stable rust compiler.
