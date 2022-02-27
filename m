From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerd-font-patcher: init at 2.1.0
Date: Sun, 27 Feb 2022 10:54:51 +0000
Message-ID: <142695.c1053494375@nixpkgs.nixlore.dev>
In-Reply-To: <142695@nixpkgs.nixlore.dev>
References: <142695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142695#issuecomment-1053494375
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @harrisonthorne Thanks for your example. I tried it with `cachix` but seems like it goes through the entire patching process every rebuild. Do you know any way to cache the final results?

This depends on your inputs. I added a pinned version of `nixpkgs` that I specifically use for these type of derivations. `nerd-font-patcher` gets updated a lot and therefore you almost always have to completely patch your fonts again, even if the font itself didn't change. 

By using a pinned version of `nerd-font-patcher`, you can kind of workaround this.
