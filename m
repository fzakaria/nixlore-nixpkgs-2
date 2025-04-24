From: "interacsion" <interacsion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Module request: config.zswap
Date: Thu, 24 Apr 2025 12:53:17 +0000
Message-ID: <119244.c2827514430@nixpkgs.nixlore.dev>
In-Reply-To: <119244@nixpkgs.nixlore.dev>
References: <119244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119244#issuecomment-2827514430
X-GitHub-Login: interacsion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

zram will only fallback to other swap devices when it is full, and will likely swap recently used pages to disk, keeping inactive pages compressed in ram. I believe it is generally not recommended to use along with other swap devices.
