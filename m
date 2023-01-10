From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: make reproducible when GZIP_NO_TIMESTAMPS is set
Date: Tue, 10 Jan 2023 17:16:42 +0000
Message-ID: <209371.r1242658495@nixpkgs.nixlore.dev>
In-Reply-To: <209371@nixpkgs.nixlore.dev>
References: <209371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209371#pullrequestreview-1242658495
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I like this env var a lot better than the generic one used before but I'm still not convinced users should have the wrapped gzip in their closures.

Why not have a wrapped gzip in stdenv and an unwrapped gzip everywhere else?
