From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: mark streamLayerdImage result as isExe
Date: Mon, 05 Oct 2020 09:01:57 +0000
Message-ID: <99375.c703501504@nixpkgs.nixlore.dev>
In-Reply-To: <99375@nixpkgs.nixlore.dev>
References: <99375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99375#issuecomment-703501504
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree that overly polymorphic code is a bad idea, so I've removed the extra function that wasn't quite necessary.

For compatibility, Arion supports both the stream and build variations. Adding only the `isExe` attribute makes that just a little bit more robust and it could be useful for some other application, particularly if their code doesn't control the expression that produces the image.
