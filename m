From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: makeBinaryWrapper: Variable expansion at runtime
Date: Thu, 12 May 2022 14:44:35 +0000
Message-ID: <172583.c1125084193@nixpkgs.nixlore.dev>
In-Reply-To: <172583@nixpkgs.nixlore.dev>
References: <172583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172583#issuecomment-1125084193
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> but instead cause weird differences in behavior between platforms.

One question: why are we having different behaviors between platforms? Should be because we use different C libs right? Can we just force the binary wrappers on Darwin to use glibc instead of whatever Darwin uses by default?
