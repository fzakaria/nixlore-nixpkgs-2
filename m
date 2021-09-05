From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libjxl: unstable-2021-06-22 -> 0.5
Date: Sun, 05 Sep 2021 19:07:01 +0000
Message-ID: <136795.c913207993@nixpkgs.nixlore.dev>
In-Reply-To: <136795@nixpkgs.nixlore.dev>
References: <136795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136795#issuecomment-913207993
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a feeling actually that the failure that we're seeing on macos is simply down to hydra's virtualized macos confusing the vendored `highway` into using illegal instructions. ~A build gets significantly further on a non-virtualized mac.~ Passes completely for 0.5.

Now I've just got to figure out how to skip this `highway`-related test for hydra's sake.
