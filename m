From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxHeaders: 5.5 -> 5.9.8
Date: Fri, 13 Nov 2020 12:46:58 +0000
Message-ID: <103575.c726745571@nixpkgs.nixlore.dev>
In-Reply-To: <103575@nixpkgs.nixlore.dev>
References: <103575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103575#issuecomment-726745571
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think this change is a good idea: updates to `linuxHeaders` cause mass-rebuilds and need to go to staging.
> 
> If we couple the `linuxHeaders` version to `linux_latest`, this means that all `linux_latest` updates need to go to staging as well. This is bad because we often need to update `linux_latest` quickly for security patches.
>
But do we often need to bump it across major versions? This uses the *branch name*, not the precise version.
