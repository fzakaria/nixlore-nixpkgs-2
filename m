From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] imlib2: support webp by default, use full package in image viewers
Date: Mon, 26 Sep 2022 21:45:05 +0000
Message-ID: <193096.c1258669057@nixpkgs.nixlore.dev>
In-Reply-To: <193096@nixpkgs.nixlore.dev>
References: <193096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193096#issuecomment-1258669057
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, of course. In that case I suggest a compromise: set webp to `true` as it was (this keeps the closure size at around 50 MB), keep the rest to `false`, and use `imlib2Full` for feh (and others?).
