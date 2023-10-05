From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] python3Packages.xtensor-python: 0.25.1 -> 0.26.1
Date: Thu, 05 Oct 2023 23:38:35 +0000
Message-ID: <225904.c1749796871@nixpkgs.nixlore.dev>
In-Reply-To: <225904@nixpkgs.nixlore.dev>
References: <225904@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225904#issuecomment-1749796871
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar hey thank you a lot for picking this up and sorry I didn't react up until now. I think packaging two xsimd releases is a good solution. I'm not sure how I feel about passing `xsimd = null` because when you see a `null` in `buildInputs` you don't necessarily know which input has been nullified. I probably like the explicit bool more
