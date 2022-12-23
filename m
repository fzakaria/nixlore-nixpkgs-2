From: "buckley310" <buckley310@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.11] netdata: 1.36.1 -> 1.37.1
Date: Fri, 23 Dec 2022 09:59:38 +0000
Message-ID: <207270.c1363803878@nixpkgs.nixlore.dev>
In-Reply-To: <207270@nixpkgs.nixlore.dev>
References: <207270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207270#issuecomment-1363803878
X-GitHub-Login: buckley310
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FWIW, I've tested out df61c8e04e120e0d6dd5dc1aa7fb78b342ea29cf and it works, and checks in with netdata cloud. So :+1: if we decide to merge.

Upstream's opinion on updates seems pretty clear.
If we do go the patch backporting route, I think the netdata cloud dashboard will still scream at us, unfortunately.
![image](https://user-images.githubusercontent.com/2379774/207699731-2c3b0eb6-4f18-42f8-bc6f-673fabe1bb1f.png)
