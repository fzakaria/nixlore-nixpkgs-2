From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nerdfonts: disable Windows font variants (by default)
Date: Tue, 14 Jul 2020 08:16:00 +0000
Message-ID: <93051.c658040390@nixpkgs.nixlore.dev>
In-Reply-To: <93051@nixpkgs.nixlore.dev>
References: <93051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93051#issuecomment-658040390
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am pretty sure this decreases the closure size considerably. 
The Noto archive from the releases page is ~900 MB in size, since there are 3 variants of every font file (Normal, Mono and Windows), we can expect the closure size to shrink by 33%, by 300MB; and this would be without any other fonts. I'll test this when I get home.

Putting this behind a guard makes sense, I forgot about Nix on Windows.
