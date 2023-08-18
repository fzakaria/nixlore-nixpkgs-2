From: "felixsinger" <felixsinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.4.287 -> 1.5.517
Date: Fri, 18 Aug 2023 14:05:49 +0000
Message-ID: <249762.c1683973129@nixpkgs.nixlore.dev>
In-Reply-To: <249762@nixpkgs.nixlore.dev>
References: <249762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249762#issuecomment-1683973129
X-GitHub-Login: felixsinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There seem to be multiple issues with latest Protobuf and gRPC versions at the very least. I guess we can try disabling gRPC and keeping the old version...

Since Mumble does not support gRPC anymore, let's just disable it.
