From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.uvicorn: 0.17.5 -> 0.17.6
Date: Thu, 26 May 2022 21:53:01 +0000
Message-ID: <174783.c1139093417@nixpkgs.nixlore.dev>
In-Reply-To: <174783@nixpkgs.nixlore.dev>
References: <174783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174783#issuecomment-1139093417
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can we filter `home-assistant-component-tests*` out of the rebuild count?

Should be easy to ignore in https://github.com/NixOS/ofborg/blob/e56a1e18ec6ade1db30cb443ed1cb4d9c2b05fe2/ofborg/src/tagger.rs#L158-L173.
