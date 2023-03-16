From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] insomnia: Add gappsWrapperArgs to wrapProgram
Date: Thu, 16 Mar 2023 08:13:38 +0000
Message-ID: <221441.c1471495363@nixpkgs.nixlore.dev>
In-Reply-To: <221441@nixpkgs.nixlore.dev>
References: <221441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221441#issuecomment-1471495363
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I guess `preFixup` should be converted to `makeWrapperArgs` to avoid double wrapping.

Also, please fix the commit message according to [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).
