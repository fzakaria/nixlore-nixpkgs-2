From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Sat, 13 Mar 2021 11:13:03 +0000
Message-ID: <112477.c798173960@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-798173960
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@happysalada are you talking about end users using Nix to build an Elixir release, but not using NixOS to deploy it? I admit this possibility completely slipped my mind 😅

To my knowledge, an empty `runtime.exs` doesn't do anything if it stays empty. We could also add a `runtimeConfigSupport` option to `releaseMix`.
