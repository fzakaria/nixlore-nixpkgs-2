From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/hip: add module to easily fix software with hardcoded hip path
Date: Thu, 10 Nov 2022 14:49:16 +0000
Message-ID: <200537.c1310405983@nixpkgs.nixlore.dev>
In-Reply-To: <200537@nixpkgs.nixlore.dev>
References: <200537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200537#issuecomment-1310405983
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Preferably, we should patch software that uses hardcoded ``/opt/rocm`` paths, and send a patch to upstream.
Something like a argument to the executable ``-rocm-path``. (For the patch to upstream, nixpkgs patch can just be a straight substitute)
