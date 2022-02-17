From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.11] types.singleLineStr: strings that don't contain '\n'
Date: Thu, 17 Feb 2022 15:01:58 +0000
Message-ID: <156073.c1043043253@nixpkgs.nixlore.dev>
In-Reply-To: <156073@nixpkgs.nixlore.dev>
References: <156073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156073#issuecomment-1043043253
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is breaking quite a number of automatic installations for me. The new verification is nice but it seems like a very rude breaking change to the API which deserves holding for the next release and release notes. Ideally we would revert on stable and the original author would add release notes for 22.11.
