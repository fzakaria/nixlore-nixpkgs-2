From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 channel advances before thunderbird is built
Date: Tue, 01 Dec 2020 09:30:59 +0000
Message-ID: <104678.c736343162@nixpkgs.nixlore.dev>
In-Reply-To: <104678@nixpkgs.nixlore.dev>
References: <104678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104678#issuecomment-736343162
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, we had [a series of timeouts](https://hydra.nixos.org/build/131560211#tabs-buildsteps) on Hydra for that particular build.  I don't know why and I could never reproduce these locally (which isn't an overloaded machine but maybe that's not a significant difference here).  For now I kept restarting it until it succeeded.
