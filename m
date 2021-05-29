From: "hmenke" <hmenke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unbound config emitted with wrong order of keys
Date: Sat, 29 May 2021 14:54:45 +0000
Message-ID: <124780.c850846478@nixpkgs.nixlore.dev>
In-Reply-To: <124780@nixpkgs.nixlore.dev>
References: <124780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124780#issuecomment-850846478
X-GitHub-Login: hmenke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's totally fine that unbound is a freeform module and the benefits outweigh the drawbacks by far. Acutally I think this might even be worth an upstream bugreport, because having the order matter in a config file is almost always bad UX.
