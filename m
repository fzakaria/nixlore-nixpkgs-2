From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gpxsee: 11.6 -> 11.9
Date: Tue, 22 Nov 2022 17:01:02 +0000
Message-ID: <202131.c1323985856@nixpkgs.nixlore.dev>
In-Reply-To: <202131@nixpkgs.nixlore.dev>
References: <202131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202131#issuecomment-1323985856
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > That's qt5 build.
> 
> Ah yes, but that _should_ work as there are no changes to that. Do you mind trying to just build the latest version but without any of the other changes (although they really shouldn't make a difference)?

Yes, the same issue on master, looks like qttools is broken on darwin.
