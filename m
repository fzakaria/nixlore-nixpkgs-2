From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] grpc: 1.37.1 -> 1.38.0
Date: Sat, 22 May 2021 14:10:46 +0000
Message-ID: <123855.c846413834@nixpkgs.nixlore.dev>
In-Reply-To: <123855@nixpkgs.nixlore.dev>
References: <123855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123855#issuecomment-846413834
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure that grpc 1.38 is supposed to work with the current abseil version?  The grpc pkg-config files require `absl_base` and more, but our abseil version doesn't even provide pkg-config files.

This breaks at least `bear`.  Upgrading abseil fixes this.  #124030
