From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bind: enable unit tests
Date: Thu, 28 Mar 2024 10:31:29 +0000
Message-ID: <192962.c2024870450@nixpkgs.nixlore.dev>
In-Reply-To: <192962@nixpkgs.nixlore.dev>
References: <192962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192962#issuecomment-2024870450
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't take it anymore.  I disabled the tests now (d7d6471a6958).

Feel free to do partial test instead of full disabling, or anything that's relatively reliable.

EDIT: it was still sensitive on darwin as well, e.g. https://hydra.nixos.org/build/254115329/nixlog/1/tail
