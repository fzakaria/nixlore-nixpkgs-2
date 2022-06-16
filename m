From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] parsedmarc, geoipupdate: Improve secrets handling and more
Date: Thu, 16 Jun 2022 10:08:46 +0000
Message-ID: <177783.c1157481293@nixpkgs.nixlore.dev>
In-Reply-To: <177783@nixpkgs.nixlore.dev>
References: <177783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177783#issuecomment-1157481293
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, sorry for pinging you - I figured you did, since you updated the parsedmarc package :)

Yes, this pattern is used in a few other modules already - gitlab, keycloak, engelsystem, discourse, filebeat, bookstack and snipe-it. It increases complexity somewhat, but also greatly enhances flexibility, since any option can now be secret, not just a certain set of predefined ones. I think this meshes very well with the philosophy of [RFC 0042](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md). I'm also looking into if this can be shared better, perhaps as an addition to `pkgs.formats`, to reduce the duplication between modules.
