From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] plausible: 1.3.0 -> 1.4.0
Date: Thu, 28 Oct 2021 15:04:18 +0000
Message-ID: <143345.c953935134@nixpkgs.nixlore.dev>
In-Reply-To: <143345@nixpkgs.nixlore.dev>
References: <143345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143345#issuecomment-953935134
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@yu-re-ka yarn2nix says `unsupported file:path, ignoring` basically.
(in our case it's fine, because we give it the right path later, but it's a bit cheating).
I think the best solution in this case is just to change the package.json to get the real version numbers.
