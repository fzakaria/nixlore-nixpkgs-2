From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] mumble: 1.4.287 -> 1.5.517
Date: Fri, 18 Aug 2023 05:50:47 +0000
Message-ID: <249762.c1683388230@nixpkgs.nixlore.dev>
In-Reply-To: <249762@nixpkgs.nixlore.dev>
References: <249762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249762#issuecomment-1683388230
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So yeah, disabling gRPC _and_ downgrading Protobuf works. I guess we can try doing that, unless someone is willing to patch the current version of Mumble to build with the new gRPC...
