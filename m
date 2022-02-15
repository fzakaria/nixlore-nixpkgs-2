From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.psygnal: 0.3.0 -> 0.3.3
Date: Tue, 15 Feb 2022 08:58:13 +0000
Message-ID: <160105.r882656930@nixpkgs.nixlore.dev>
In-Reply-To: <160105@nixpkgs.nixlore.dev>
References: <160105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160105#pullrequestreview-882656930
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the same question as with the previous update:

- The upstream apparently updates in step with `magicgui` and i think the `magicgui` derivation [doesn't work](https://github.com/NixOS/nixpkgs/pull/159177#issuecomment-1037169810) with `nixpkgs-update`
- Do we not mark the derivation as broken for python 3.10? (I expect shibokeh2/qt stuff will be eventually fixed for py310?)
