From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3 "Found duplicated packages in closure"
Date: Wed, 27 Sep 2023 04:12:39 +0000
Message-ID: <255810.c1736642789@nixpkgs.nixlore.dev>
In-Reply-To: <255810@nixpkgs.nixlore.dev>
References: <255810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255810#issuecomment-1736642789
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the failure to a3916398458f9dee7efb6cc12bc2b1d28980d38e.

Not sure how to properly fix it.  For now I just reverted that commit in a fork of the nixpkgs repo and things are working again.
