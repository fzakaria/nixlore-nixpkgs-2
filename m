From: "ddelabru" <ddelabru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Mon, 06 Dec 2021 21:21:38 +0000
Message-ID: <148479.c987231303@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-987231303
X-GitHub-Login: ddelabru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @ddelabru could you test that you are able:
> 
>     1. to use the fundamental plugins (like VCV VCO, Scope, etc.)

The tutorial patch seems to include all these, and it works beautifully: the basic VCO, the wavetable VCO, scope, mixer, VCA, ADSR envelope generators, etc.

>     2. to save a patch (I had to fix a bad crash due to some gtk stuff missing when I was building the package)

Added the VCV Recorder module to the tutorial patch, saved it, and then closed and reopened Rack, and was able to load the saved patch without a problem.
