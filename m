From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] web-ext: build with NODE_ENV=production
Date: Thu, 05 Oct 2023 23:05:10 +0000
Message-ID: <256175.c1749773230@nixpkgs.nixlore.dev>
In-Reply-To: <256175@nixpkgs.nixlore.dev>
References: <256175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256175#issuecomment-1749773230
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if we should instead be using `--omit=dev` on the `npmBuildHook` so that way the build script is always run with `NODE_ENV=production` implicitly? (edit: perhaps that's too unintuitive... maybe just doing `export NODE_ENV=production` explicitly at the end of the configure hook is as better idea)
