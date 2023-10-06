From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Fri, 06 Oct 2023 10:09:25 +0000
Message-ID: <225904.c1750336783@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#issuecomment-1750336783
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @doronbehar hey thank you a lot for picking this up and sorry I didn't react up until now. I think packaging two xsimd releases is a good solution. I'm not sure how I feel about passing `xsimd = null` because when you see a `null` in `buildInputs` you don't necessarily know which input has been nullified. I probably like the explicit bool more

I agree with that too! Better to use `lib.optionals`...
