From: "poita66" <poita66@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cura: 4.7.1 -> 4.8.0
Date: Wed, 25 Nov 2020 01:45:50 +0000
Message-ID: <103941.c733409365@nixpkgs.nixlore.dev>
In-Reply-To: <103941@nixpkgs.nixlore.dev>
References: <103941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103941#issuecomment-733409365
X-GitHub-Login: poita66
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Hmm, did you change anything else in the last push?

I've looked through the commits and the only change I can see is the fdm_materials, but I'll do a diff against the old branch to be sure.
 
> Now `nixpkgs-review pr --checkout commit 103941` gets me a segfault on NixOS:

Last weekend I was able to run Cura by just building it with nix-build and running the result. I'll have a closer look when I have time (hopefully tonight).
