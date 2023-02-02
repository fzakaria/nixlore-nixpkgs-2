From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] meson: fix checks on darwin
Date: Thu, 02 Feb 2023 09:58:59 +0000
Message-ID: <214046.c1413456493@nixpkgs.nixlore.dev>
In-Reply-To: <214046@nixpkgs.nixlore.dev>
References: <214046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214046#issuecomment-1413456493
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd probably make the patch conditional (until the next rebuild) to save some time on Hydra, though it probably wouldn't be a big deal yet (but getting worse every hour).
