From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl: 7.76.1 -> 7.77.0
Date: Sun, 30 May 2021 18:27:45 +0000
Message-ID: <124502.c851041424@nixpkgs.nixlore.dev>
In-Reply-To: <124502@nixpkgs.nixlore.dev>
References: <124502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124502#issuecomment-851041424
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, the conclusion was that this is indeed the first time a macos framework in included in the curl loop, so there's no prior art.

I think there are two possibilities:

a) hack the curl build system to allow building a `SystemConfiguration`-less version. Easiest solution short-term.. unpredictable maintenance burden long-term depending on curl upstream changes?
b) create an overridden, bootstrappable `SystemConfiguration`. Having a little look at this at the moment.
