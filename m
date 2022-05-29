From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Infinite recursion encountered after updating to nixpkgs with warnUndeclaredOptions
Date: Sun, 29 May 2022 08:38:19 +0000
Message-ID: <175196.c1140403872@nixpkgs.nixlore.dev>
In-Reply-To: <175196@nixpkgs.nixlore.dev>
References: <175196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/175196#issuecomment-1140403872
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixing in #175265. Thanks for reporting. That trace was very useful.
Also apologies for the inconvenience.
#171014 lays the foundation for well-documented, mergeable Nixpkgs `config` that rejects typos. I hope you'll benefit from it someday.
