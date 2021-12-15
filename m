From: "danderson" <danderson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] influxdb2: 2.0.8 -> 2.1.1, split influx-cli
Date: Wed, 15 Dec 2021 19:06:11 +0000
Message-ID: <150815.r833251402@nixpkgs.nixlore.dev>
In-Reply-To: <150815@nixpkgs.nixlore.dev>
References: <150815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150815#pullrequestreview-833251402
X-GitHub-Login: danderson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

This is a dupe of https://github.com/NixOS/nixpkgs/pull/147679 , which does a bunch more stuff to the main influxdb derivation. Could you review that one instead?

In particular, I recombined influx-cli into the main package rather than split it out, for backwards compatibility. If we want to do something else, let's discuss over there?
