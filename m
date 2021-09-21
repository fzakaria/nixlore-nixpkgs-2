From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Frozen haskellPackages set for 21.05 to ease backporting bug fix releases
Date: Tue, 21 Sep 2021 22:00:27 +0000
Message-ID: <138407.c924418687@nixpkgs.nixlore.dev>
In-Reply-To: <138407@nixpkgs.nixlore.dev>
References: <138407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138407#issuecomment-924418687
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have the nagging feeling that this solution will fail in expected and unexpected ways. I am especially unsatisfied with the fact, that with this setup a hackage bump on stable can cause eval errors. Never-the-less I think this is a strict improvement over the status quo. So I think we can go ahead with this.
