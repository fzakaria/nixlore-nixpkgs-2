From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] OpenStack: init several clients
Date: Wed, 15 Sep 2021 09:49:34 +0000
Message-ID: <137838.c919870127@nixpkgs.nixlore.dev>
In-Reply-To: <137838@nixpkgs.nixlore.dev>
References: <137838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137838#issuecomment-919870127
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ironicclient, heatclient, and manilaclient can act as plugins to openstackclient. All you need to do is add them to openstackclient's propagatedBuildInputs.

@SuperSandro2000 Bring back the plugin system? If yes, @angustrau would be nice if you implemented it. I'm new to OpenStack and I'm porting the client so I can *start* using it.

> manilaclient may need to have its tests converted to passThru to avoid infinite recursion. 

Done.

> The list of all openstackclient plugins can be found [here](https://docs.openstack.org/python-openstackclient/latest/contributor/plugins.html#plugins), although it seems to be incomplete.

I'm porting the clients blindly following dependencies order. I've ported `python-neutronclient` but it was deprecated. If you have a clear picture of what should and shouldn't be done, let me know. Btw, I've sent you an e-mail but I got no answer. I wonder if you received it. I have some questions on OpenStack beyond this PR, if that is okay ofc.
