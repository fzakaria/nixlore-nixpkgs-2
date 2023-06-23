From: "devpikachu" <devpikachu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cloudflare-warp: 2023.3.398 -> 2023.3.470
Date: Fri, 23 Jun 2023 10:40:00 +0000
Message-ID: <238421.c1604090774@nixpkgs.nixlore.dev>
In-Reply-To: <238421@nixpkgs.nixlore.dev>
References: <238421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238421#issuecomment-1604090774
X-GitHub-Login: devpikachu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

  Of course, I will be looking into getting this PR ready for merge this weekend. Kind regards,Andrei Havae: ***@***.***: ***@***.*** On Fri, Jun 23, 2023 at 13:32, Lily Foster ***@***.***> wrote:  
To be clearer about @drishal's comment, the unpackPhase this derivation has is no longer necessary after dpkg got a setup hook to automagically handle it in #225504 (and because it uses rec {} and ${src} just overriding src is not enough for overriding the derivation)
It should be removed now, if you'd like to incorporate that change into this PR as well. Thank you for your contribution @devpikachu!

—Reply to this email directly, view it on GitHub, or unsubscribe.You are receiving this because you were mentioned.Message ID: ***@***.***>
