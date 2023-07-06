From: "Luflosi" <Luflosi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2: 202302 -> 202305
Date: Thu, 06 Jul 2023 13:15:05 +0000
Message-ID: <241786.c1623661319@nixpkgs.nixlore.dev>
In-Reply-To: <241786@nixpkgs.nixlore.dev>
References: <241786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241786#issuecomment-1623661319
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't tell if this is a good or a bad idea. If you look at https://github.com/tianocore/edk2/commit/4ca4041b0dbb310109d9cb047ed428a0082df395 for example, there are more changes than just changes to the openssl submodule. This may or may not lead to issues when we change the openssl version.
