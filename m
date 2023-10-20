From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] mastodon: 4.1.9 -> 4.2.1
Date: Fri, 20 Oct 2023 18:00:11 +0000
Message-ID: <251950.c1773168984@nixpkgs.nixlore.dev>
In-Reply-To: <251950@nixpkgs.nixlore.dev>
References: <251950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251950#issuecomment-1773168984
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is expected to work if you only need one streaming instance with one thread. People with bigger instances would run into problems if I understood it right. But maybe this isn't how the Nixpkgs module is used so far anyway?
