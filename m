From: "ardumont" <ardumont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fmt: Open enableShared option
Date: Tue, 14 Jul 2020 15:47:45 +0000
Message-ID: <93101.c658257342@nixpkgs.nixlore.dev>
In-Reply-To: <93101@nixpkgs.nixlore.dev>
References: <93101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93101#issuecomment-658257342
X-GitHub-Login: ardumont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now, i don't really get why it makes a difference in [1] though but meh

I have the answer now, tl; dr i upgraded the fmt deps (which is already new in
nixpkgs-unstable). And somehow, I finally conflated this upgrade with that flag
which was a tryout I forgot to drop...
