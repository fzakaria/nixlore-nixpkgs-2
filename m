From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atinout: fix darwin build
Date: Wed, 12 May 2021 15:42:58 +0000
Message-ID: <122634.c839877445@nixpkgs.nixlore.dev>
In-Reply-To: <122634@nixpkgs.nixlore.dev>
References: <122634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122634#issuecomment-839877445
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, annoying how it falls back to US-ASCII and not something UTF-8. I don't know if there's a middle ground that works for both Linux and Darwin, so just made an if-statement out of LANG instead. 😕
