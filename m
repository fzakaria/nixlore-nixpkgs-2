From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ROOT doesn't compile on Big Sur but the binary cache works
Date: Tue, 29 Jun 2021 02:05:26 +0000
Message-ID: <128576.c870169910@nixpkgs.nixlore.dev>
In-Reply-To: <128576@nixpkgs.nixlore.dev>
References: <128576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128576#issuecomment-870169910
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like it should be an easy fix: use the framework stub for CoreSymbolication. I've opened a PR (https://github.com/NixOS/nixpkgs/pull/128581) but have run out of time to test it right now.
