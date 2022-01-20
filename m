From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] XMonad: enable configured recompile
Date: Thu, 20 Jan 2022 10:26:22 +0000
Message-ID: <155478.c1017328393@nixpkgs.nixlore.dev>
In-Reply-To: <155478@nixpkgs.nixlore.dev>
References: <155478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155478#issuecomment-1017328393
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

alright, the test ran on my system, and instead of sleeping we wait for xmonad to touch files which seems more robust.
