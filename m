From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] attrsets: clarify that mapAttrs maps over *leaf* attrs
Date: Wed, 25 Jan 2023 03:11:00 +0000
Message-ID: <212189.c1403039293@nixpkgs.nixlore.dev>
In-Reply-To: <212189@nixpkgs.nixlore.dev>
References: <212189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212189#issuecomment-1403039293
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth, related to [your suggestion](https://github.com/NixOS/nixpkgs/pull/212189#discussion_r1085210852), it appears that we do not have any kind of `mapAttrs` that applies the function to every node (i.e. no leaf/interior distinction).  Is that correct?  I went looking for one when I wrote #212186 but didn't find anything.

Is there a reason it was omitted?  Everybody who needs it seems to write their own recursion.
