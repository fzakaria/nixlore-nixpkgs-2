From: "IreneKnapp" <IreneKnapp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Nuclear: Remove Package
Date: Sun, 01 May 2022 05:44:29 +0000
Message-ID: <170283.c1114139631@nixpkgs.nixlore.dev>
In-Reply-To: <170283@nixpkgs.nixlore.dev>
References: <170283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170283#issuecomment-1114139631
X-GitHub-Login: IreneKnapp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, some sort of explicit separation like that seems pretty reasonable to me as an outcome. I would absolutely oppose Nuclear being depended on by stdenv (very unlikely, as stdenv is mostly compiler stuff), for all the reasons you've given, since I think that's the closest nixpkgs has to any concept of endorsement. Really the vast majority of nixpkgs is un-endorsed in my opinion, but this is not something the community has any sort of official position on, so there's room for disagreement.

I am, of course, not any sort of decision-maker here, I'm only chiming in to facilitate communication. Just to make sure that's clear.
