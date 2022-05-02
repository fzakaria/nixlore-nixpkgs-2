From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yubico-piv-tool: 2.0.0 -> 2.2.1
Date: Mon, 02 May 2022 13:10:09 +0000
Message-ID: <161198.c1114840317@nixpkgs.nixlore.dev>
In-Reply-To: <161198@nixpkgs.nixlore.dev>
References: <161198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161198#issuecomment-1114840317
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that there's a man page generated upstream at release, so we don't have to regenerate it during the build. This removes the TODO.
