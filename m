From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tremor-rs: build on darwin
Date: Sun, 09 May 2021 19:22:54 +0000
Message-ID: <122371.c835868511@nixpkgs.nixlore.dev>
In-Reply-To: <122371@nixpkgs.nixlore.dev>
References: <122371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122371#issuecomment-835868511
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No aarch64, looks like! I hope `platforms = platforms.x86_64` is ok? Not sure if we should be specific, or leave open the possibility it works on 'exotic' platforms.
