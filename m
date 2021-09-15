From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 11:11:32 +0000
Message-ID: <137838.c919925078@nixpkgs.nixlore.dev>
In-Reply-To: <137838@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#issuecomment-919925078
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Bring back the plugin system?

It is probably easier in the long run to just create an openstackclientFull package. This way we avoid the infinite recursion and can easily add and remove things. For custom combinations of plugins I would like to encourage users to create their own package via an overlay.

I expect most other clients to be not that big and not add much overhead so we can just throw them all into one package.
