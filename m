From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] glibc: 2.32-35 -> 2.33-42
Date: Thu, 01 Jul 2021 15:21:25 +0000
Message-ID: <111616.c872336162@nixpkgs.nixlore.dev>
In-Reply-To: <111616@nixpkgs.nixlore.dev>
References: <111616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111616#issuecomment-872336162
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks a lot for the clarification!

>  The final stdenv or anything later shouldn't be affected by the hack.

Agreed, that's in the end the assumption I based my original work on. But in the end I agree that your approach is more desirable.

So feel free to push your changes to this branch. We may want to start another jobset eval on Hydra, but then it should be good to go from my PoV :)
