From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mastodon: create missing static gzip and brotli files
Date: Tue, 22 Nov 2022 19:37:54 +0000
Message-ID: <187936.c1324153218@nixpkgs.nixlore.dev>
In-Reply-To: <187936@nixpkgs.nixlore.dev>
References: <187936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187936#issuecomment-1324153218
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Judging by fact that PR has not yet been adopted, they have little interest in adding such a optimization :( . If you want, service administrator can do it himself. And this optimization will increase installation time of mastodon service.
In our case the package is built once in hydra.
