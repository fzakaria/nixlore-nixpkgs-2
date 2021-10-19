From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {btcpayserver,nbxplorer}: use buildDotnetModule
Date: Tue, 19 Oct 2021 19:32:35 +0000
Message-ID: <142218.c947042538@nixpkgs.nixlore.dev>
In-Reply-To: <142218@nixpkgs.nixlore.dev>
References: <142218@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142218#issuecomment-947042538
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This doesn't work because `makeWrapperArgs` is not expanded as an array, so all elements except the first (`--run`) are discarded. You'll see this when comparing the resulting `bin/btcpayserver` files. You can use my branch as is.

Oh, I somehow never noticed. I'll revert the change for now, and PR a fix to `buildDotnetModule`.
