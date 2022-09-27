From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] protobuf3_21: 3.21.2 -> 21.5, update versioning scheme
Date: Tue, 27 Sep 2022 04:39:40 +0000
Message-ID: <191207.c1258967080@nixpkgs.nixlore.dev>
In-Reply-To: <191207@nixpkgs.nixlore.dev>
References: <191207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191207#issuecomment-1258967080
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could fix several errors[^1][^2] in https://github.com/NixOS/nixpkgs/pull/191339 because it picks up https://github.com/protocolbuffers/protobuf/pull/10271.

From my reading of the ticket, it seems that `protobufc` is built in debug mode but `protobuf` isn't? I don't know enough about building C++ programs to know for sure.

[^1]: https://malob.github.io/nix-review-tools-reports/nixpkgs:staging-next/nixpkgs_staging-next_1782066.html
[^2]: https://hydra.nixos.org/build/191476697
