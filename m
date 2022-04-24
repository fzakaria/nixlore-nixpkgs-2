From: "chvp" <chvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zeroad: prefer extracting data locally
Date: Sun, 24 Apr 2022 15:06:36 +0000
Message-ID: <170081.c1107859559@nixpkgs.nixlore.dev>
In-Reply-To: <170081@nixpkgs.nixlore.dev>
References: <170081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170081#issuecomment-1107859559
X-GitHub-Login: chvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How sure are you that this is indeed faster? I would think it depends a lot on the difference in connection speed to the wildfiregames' servers and the cache someone would use. At least in my case, the speed to the cache I use is larger than the speed to wildfiregames' servers.

Decompression of cached packages also feels quicker because they can be extracted while being downloaded.
