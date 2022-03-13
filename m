From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deno: 1.19.1 -> 1.19.3
Date: Sun, 13 Mar 2022 10:14:04 +0000
Message-ID: <163670.c1066067744@nixpkgs.nixlore.dev>
In-Reply-To: <163670@nixpkgs.nixlore.dev>
References: <163670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163670#issuecomment-1066067744
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think for package builds ofborg will only push fail status when [a fixed output derivation's hash was incorrect](https://github.com/NixOS/ofborg/blob/d934ebe9af7adcde114a4cb66cf9458cc1dd8e28/ofborg/src/message/buildresult.rs#L34), example is https://github.com/NixOS/nixpkgs/commit/a17174204ce263c7363083d0c1aaad1481fed397 (I haven't investigate that yet...)
