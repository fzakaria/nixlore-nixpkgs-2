From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua: fix on darwin by using makeBinaryWrapper
Date: Sun, 22 May 2022 19:18:27 +0000
Message-ID: <172749.c1133956887@nixpkgs.nixlore.dev>
In-Reply-To: <172749@nixpkgs.nixlore.dev>
References: <172749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172749#issuecomment-1133956887
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If there's a culprit in that PR it's most certainly [`8b79ef2` (#172366)](https://github.com/NixOS/nixpkgs/pull/172366/commits/8b79ef2cb6ac286ae3489bcc5a3e6bd546dac67f). Maybe `cctools` wasn't enough after all, though it's strange that the `makeBinaryWrapper` tests succeeded on aarch64-darwin in my [test PR](https://github.com/NixOS/nixpkgs/pull/172257).
