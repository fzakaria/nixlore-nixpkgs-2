From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] replace minimumOCamlVersion to minimalOCamlVersion
Date: Tue, 18 Jan 2022 20:16:17 +0000
Message-ID: <155506.c1015799174@nixpkgs.nixlore.dev>
In-Reply-To: <155506@nixpkgs.nixlore.dev>
References: <155506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155506#issuecomment-1015799174
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What’s the motivation?
> 
> The second commit is clearly wrong.

I fixed the description and added a link to the related discourse post

The second commit is to fix a breakage of the first one cause at least one package needs the minimalOCamlVersion so the option passes through the derivation. If it triggers a mass rebuild I will concatenate the mkDerivation output to an attrset containing both values, or if people want, just remove the old way entirely.
