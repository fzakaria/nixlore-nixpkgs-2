From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: backport binutils-2.41 fix
Date: Thu, 03 Aug 2023 19:29:48 +0000
Message-ID: <246630.r1561737135@nixpkgs.nixlore.dev>
In-Reply-To: <246630@nixpkgs.nixlore.dev>
References: <246630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246630#pullrequestreview-1561737135
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This together with https://github.com/NixOS/nixpkgs/pull/246797 builds fine on aarch64-darwin for me. Given that we have x86_64-linux and non-x86 + non-linux covered with that, I think this is good to go.

I think I'd prefer you just included this commit in https://github.com/NixOS/nixpkgs/pull/246797 though. It belongs to that changeset.

Reviewed-by: Atemu <Atemu@users.noreply.github.com>
