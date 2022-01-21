From: "Radvendii" <Radvendii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/test-driver: remove error for invalid node names
Date: Fri, 21 Jan 2022 14:36:43 +0000
Message-ID: <151470.c1018559484@nixpkgs.nixlore.dev>
In-Reply-To: <151470@nixpkgs.nixlore.dev>
References: <151470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151470#issuecomment-1018559484
X-GitHub-Login: Radvendii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If have a `nodesByHostName`, `nodesBySystemName`, in addition to the current practice of making them python variable names, then if any system has a name that's not a valid python identifier, we can just not have it be accessible in that way. It can only be accessed through the `nodesBy` dicts.

1. backward compatible
2. preserves convenient interface
3. more flexible for people writing scripts
