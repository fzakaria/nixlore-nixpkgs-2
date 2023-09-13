From: "mibmo" <mibmo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nitrokey-app2: init at 2.1.2
Date: Wed, 13 Sep 2023 16:25:28 +0000
Message-ID: <254924.c1717949452@nixpkgs.nixlore.dev>
In-Reply-To: <254924@nixpkgs.nixlore.dev>
References: <254924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254924#issuecomment-1717949452
X-GitHub-Login: mibmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm still waiting on any kind of action (that is, review or merge) on my PR but as I still use my Nitrokey 3 and intend to do so for the foreseeable future I'm still committed to keep the package (and PR as long as it takes) up to date.

Alright, well that's good to hear! :) I've added a suggestion but in general lgtm; from my perspective we can merge your PR.

> I'm not sure why you'd need pynitrokey to be packaged differently

I had it building using the packaged `pynitrokey` too so I've no idea why I was told to package it differently, but I suppose it's only a good thing if there's one less derivation to maintain. I don't think we have to go through the rigamarole of having both the application and package version.
