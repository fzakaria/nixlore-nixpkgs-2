From: "corngood" <corngood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nuget-to-nix: base_addresses[$used_source]: unbound variable
Date: Wed, 19 Oct 2022 02:48:29 +0000
Message-ID: <196676.c1283331650@nixpkgs.nixlore.dev>
In-Reply-To: <196676@nixpkgs.nixlore.dev>
References: <196676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196676#issuecomment-1283331650
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem seems to be that there's a repo in the sdk at `sdk/6.0.401/FSharp/library-packs`, containing only `FSharp.Core.6.0.6.nupkg`.  This is somehow referenced implicitly.

I'm not sure if we should do anything more to handle this situation, but the message fix should do for now.
