From: "noisersup" <noisersup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ferretdb: 0.7.1 -> 0.9.0
Date: Thu, 12 Jan 2023 15:23:41 +0000
Message-ID: <202559.c1380557936@nixpkgs.nixlore.dev>
In-Reply-To: <202559@nixpkgs.nixlore.dev>
References: <202559@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202559#issuecomment-1380557936
X-GitHub-Login: noisersup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(Another FerretDB dev here) 
We've updated sha256 for src and vendors. Doing that, we've also noticed that the current derivation doesn't include Tigris support, which is an alternative backend for PostgreSQL, so we've updated build tags to do so.
