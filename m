From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tzdata: revert to fat format
Date: Fri, 06 Nov 2020 11:48:36 +0000
Message-ID: <102946.c723039170@nixpkgs.nixlore.dev>
In-Reply-To: <102946@nixpkgs.nixlore.dev>
References: <102946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102946#issuecomment-723039170
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> this needs to target staging-next.

I've changed base, hesitantly, because I think this should be applied asap. A bug like this seems to be much worse than a bunch of build failures. The risk here is that some number of programs is returning wrong times to unsuspecting users.
