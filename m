From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update JAX and fix aarch64-darwin build
Date: Tue, 18 Apr 2023 19:53:26 +0000
Message-ID: <219778.c1513716522@nixpkgs.nixlore.dev>
In-Reply-To: <219778@nixpkgs.nixlore.dev>
References: <219778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219778#issuecomment-1513716522
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Every time I try to run nixpkgs-review it hangs, apparently on the cvxpy test suite. Not sure why as the cvxpy build does not seem to hang either on this branch or on master.

I've been continuously suffering from cvxpy tests when running parallel builds, and I haven't quite figured out why. Upstream github actions reveal that their tests take at most two minutes
