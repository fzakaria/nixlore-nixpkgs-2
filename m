From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/restic: add pre and post start options
Date: Sat, 12 Jun 2021 01:21:55 +0000
Message-ID: <126479.c859976615@nixpkgs.nixlore.dev>
In-Reply-To: <126479@nixpkgs.nixlore.dev>
References: <126479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126479#issuecomment-859976615
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works wonderfully! The type is `lib.types.lines` so everything automatically merges. Additionally you can even use `lib.mkBefore`, `lib.mkAfter`, or other related functions to control exactly how the merge occurs. The module system is very powerful.
