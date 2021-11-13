From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cpython: 3.9.6 -> 3.9.8; init at 3.11.0a2
Date: Sat, 13 Nov 2021 15:56:35 +0000
Message-ID: <145752.c968090159@nixpkgs.nixlore.dev>
In-Reply-To: <145752@nixpkgs.nixlore.dev>
References: <145752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145752#issuecomment-968090159
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I tried that earlier and it doesn't apply cleanly.

Maybe just use `substituteInPlace` or something else them. It doesn't seem that the patch does too much.

> Also I'm not sure what happened between `0.810` and `0.910` and if there are other patches this depends on.

Yeah, this is my fear previously too, but looking at the comments from PR upstream seems comfortable with the patch.

We should at least try and see if it works. I think upstream has a good amount of tests.
