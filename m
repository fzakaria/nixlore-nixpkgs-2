From: "kevincox" <kevincox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/locale: set TZ to :/etc/localtime
Date: Tue, 23 Feb 2021 00:43:39 +0000
Message-ID: <113555.c783784181@nixpkgs.nixlore.dev>
In-Reply-To: <113555@nixpkgs.nixlore.dev>
References: <113555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113555#issuecomment-783784181
X-GitHub-Login: kevincox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am slightly hesitant as this is a glibc extension that we are setting for a POSIX defined variable but I think that the benefits outweigh the downside especially because it is easy to mitigate if it causes a problem.

However golang is popular enough that I think we need to get that patch in before this is merged. As this isn't urgent I think just waiting for the patch to make it into a stable release is probably the best approach.
