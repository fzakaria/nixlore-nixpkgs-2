From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] glibc: 2.37-39 -> 2.38-23
Date: Sat, 02 Sep 2023 11:14:34 +0000
Message-ID: <247401.c1703804272@nixpkgs.nixlore.dev>
In-Reply-To: <247401@nixpkgs.nixlore.dev>
References: <247401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1703804272
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@amjoseph-nixpkgs thanks a lot for taking such a thorough look and also sanity-checking various platforms! As requested, I rebased onto staging-next again (not staging on purpose, so we can diff against the staging-next jobset in Hydra) and checked that stdenv+hello build fine on `x86_64-linux`.

My CC was about one thing in particular btw: seems as if we're all not so sure whether glibc has been built w/o fortification so far (where applicable). Though _AFAIU_ this is unfrotunately the case and I wanted to double-check if my assessment is correct (or do you agree because of your :+1: in https://github.com/NixOS/nixpkgs/pull/247401#issuecomment-1666729874?)
