From: "NobbZ" <NobbZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elixir: remove "stray" reference from its BEAM artifacts
Date: Wed, 14 Sep 2022 18:56:07 +0000
Message-ID: <191200.c1247177933@nixpkgs.nixlore.dev>
In-Reply-To: <191200@nixpkgs.nixlore.dev>
References: <191200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191200#issuecomment-1247177933
X-GitHub-Login: NobbZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I mean in elixir they should already be stripped.

`debugInfo` is `false`, so debug should never end up in the build.

Sadly BEAMdeas does not work for me, and I haven't found a quick way to inspect the beam ASM. 

Though I will do some experiments later with an override and see if explicit stripping actually changes the situation.
