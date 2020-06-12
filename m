From: "priegger" <priegger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3.7-apsw fails tests on 20.03
Date: Fri, 12 Jun 2020 20:40:39 +0000
Message-ID: <90097.c643474524@nixpkgs.nixlore.dev>
In-Reply-To: <90097@nixpkgs.nixlore.dev>
References: <90097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90097#issuecomment-643474524
X-GitHub-Login: priegger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh: I was also trying this, I did not know about the fix in python-unstable. I think the apsw version needs to be in sync with sqlite, so w eneed 3.31 or an sqlite version bump.
