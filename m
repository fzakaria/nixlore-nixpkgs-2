From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: adding advanced logs configuration
Date: Fri, 03 Jul 2026 20:18:52 +0000
Message-ID: <224654.c4879140790@nixpkgs.nixlore.dev>
In-Reply-To: <224654@nixpkgs.nixlore.dev>
References: <224654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224654#issuecomment-4879140790
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, this seems like an excessive amount of code for relatively little gain to me: due to this being `listOf submodule` you can't override anything anyways (and I'm not sure if you'd need that in the first place!), so idk if that's so useful?

I couldn't find another solution, I'm not very familiar with all the features of the Nix programming language.
This PR will make it easier to configure logs.
