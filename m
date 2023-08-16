From: "oddlama" <oddlama@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/influxdb2: automatic initial setup and nixos tests
Date: Wed, 16 Aug 2023 09:16:44 +0000
Message-ID: <249211.c1680253477@nixpkgs.nixlore.dev>
In-Reply-To: <249211@nixpkgs.nixlore.dev>
References: <249211@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249211#issuecomment-1680253477
X-GitHub-Login: oddlama
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Overall I like the idea of declarative setup, but the implementation looks overly complicated. Can we first get the part that can be done with `influx setup` in and figure out better ways to do the rest?

Sure we could do that, but how would you propose to make this simpler? Since there's no first class provisioning in influx there'll always be a lot of "manual" work to get it done
