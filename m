From: "McDutchie" <McDutchie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glibc: Fix _CS_PATH to include default profile
Date: Tue, 04 Jan 2022 12:49:53 +0000
Message-ID: <94937.c1004781854@nixpkgs.nixlore.dev>
In-Reply-To: <94937@nixpkgs.nixlore.dev>
References: <94937@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94937#issuecomment-1004781854
X-GitHub-Login: McDutchie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > /bin and /usr/bin are unused in NixOS.
> 
> but not when nixpkgs is used in another Distro. I think it is save to add the new entry but not to remove the default entries.

Surely another distro that uses nixpkgs would use their own libc and not NixOS's version of glibc.

Besides, you cannot know for sure what the correct default directories on any other OS are.
