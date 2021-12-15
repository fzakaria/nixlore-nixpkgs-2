From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] influxdb2: 2.0.8 -> 2.1.1
Date: Wed, 15 Dec 2021 19:20:15 +0000
Message-ID: <147679.r833268199@nixpkgs.nixlore.dev>
In-Reply-To: <147679@nixpkgs.nixlore.dev>
References: <147679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147679#pullrequestreview-833268199
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

We need to drop our UI stuff now that it's prebuilt (see https://github.com/NixOS/nixpkgs/pull/150815/files).

To discuss: I'd say that it's better to have separate packages for ui and for the server, and one package that does `buildEnv` for backwards compatibility (which we can drop later). This both makes it more parallel and gives us ability to bump them separately.
