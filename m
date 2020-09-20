From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ihatemoney: disable sandbox unfriendly tests
Date: Sun, 20 Sep 2020 22:08:57 +0000
Message-ID: <98060.c695842505@nixpkgs.nixlore.dev>
In-Reply-To: <98060@nixpkgs.nixlore.dev>
References: <98060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98060#issuecomment-695842505
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@symphorien yea, that's fair. These failures might be indicative of an actual failure.

 I guess it's just the tests are viewing the errors as "clients" and all that gets dumped is "unable to reach service" which isn't helpful.
