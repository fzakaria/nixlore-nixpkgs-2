From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Fri, 30 Oct 2020 00:52:07 +0000
Message-ID: <101369.c719105411@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-719105411
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this PR is against master, do you plan to backport this to 20.09?
I'm asking because I don't know how much master and release-20.09 differ in their Qt version usage due to things like #98657. 

I currently have to postpone my upgrade to 20.09 because of running into the marked-broken `breeze` as described in #100854, so I need to know whether this PR will tackle that or whether that needs to be reported separately.
