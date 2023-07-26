From: "Kranzes" <Kranzes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] twingate client: 1.0.60 -> 1.0.83
Date: Wed, 26 Jul 2023 11:54:48 +0000
Message-ID: <244164.c1651660121@nixpkgs.nixlore.dev>
In-Reply-To: <244164@nixpkgs.nixlore.dev>
References: <244164@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244164#issuecomment-1651660121
X-GitHub-Login: Kranzes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > But that still doesn't explain why when I have `twingated` from this PR (`1.0.83+88994`) it shows `1.0.83+88917`.
> 
> this is because building binary itself and forming appropriate *.nix file happen in different CI jobs, that's why they have different number after "+". Now it can't be changed, 'cause it influences on the url, but if this is very critical - I'll rework this in future.
> 
> Also I noticed that our bot didn't take into account some changes to module made by someone earlier and just overwrote them. So I reverted it back. @antonshkurenko pushed one more commit, now all should be fine.

The mismatched version thing is causing the nixos test to fail, I'll let it slide though now that we know what caused it.
