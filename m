From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vlang: improve darwin situation
Date: Tue, 16 May 2023 13:04:34 +0000
Message-ID: <232219.c1549628531@nixpkgs.nixlore.dev>
In-Reply-To: <232219@nixpkgs.nixlore.dev>
References: <232219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232219#issuecomment-1549628531
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The darwin compilation still fails, but it's down to one single tool that fails, vshare. it's failing on a missing Cocoa.h header, I've tried everything to pass that header, it just doesn't want to find it.

Maybe something like `-ldflags -F${darwin.apple_sdk.frameworks.Cocoa}/Library/Frameworks`?
