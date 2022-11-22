From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: create missing static gzip and brotli files
Date: Tue, 22 Nov 2022 19:15:50 +0000
Message-ID: <187936.c1324133395@nixpkgs.nixlore.dev>
In-Reply-To: <187936@nixpkgs.nixlore.dev>
References: <187936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187936#issuecomment-1324133395
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm struggling to see how this fixes a NixOS specific problem? Wouldn't this better entirely solved on upstreams side, as you are already partly doing?

I added a PR to upstream to compress files into brotli format. But the scripts in upstream do not compress all files. Сurrent PR adds compression to missing files.
