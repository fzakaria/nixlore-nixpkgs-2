From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lutris / wine: takes forever to compile
Date: Wed, 17 Jun 2020 15:12:39 +0000
Message-ID: <90668.c645436326@nixpkgs.nixlore.dev>
In-Reply-To: <90668@nixpkgs.nixlore.dev>
References: <90668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90668#issuecomment-645436326
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lutris-free` [is built on Hydra](https://hydra.nixos.org/job/nixpkgs/trunk/lutris-free.x86_64-linux), so you shouldn't need to build that one at all.  I even tried to "build" it on your 0a146054bdf and I received it all from cache.  I'm not sure what's the problem in your case.
