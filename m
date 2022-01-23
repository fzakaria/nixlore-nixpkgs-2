From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] imlib2: 1.7.3 -> 1.7.5
Date: Sun, 23 Jan 2022 18:11:48 +0000
Message-ID: <156187.c1019538081@nixpkgs.nixlore.dev>
In-Reply-To: <156187@nixpkgs.nixlore.dev>
References: <156187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156187#issuecomment-1019538081
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So `giblib` is a dead project (no more website, no sources) and the only thing depending on it (`scrot`) was updated upstream to use `imlib2` directly and drop the dependency.

So `scrot` is updated and `giblib` is removed from nixpkgs.
