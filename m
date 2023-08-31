From: "borg1622" <borg1622@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud service: erroneous extraOptions parsing/conversion
Date: Thu, 31 Aug 2023 10:07:01 +0000
Message-ID: <252445.c1700747564@nixpkgs.nixlore.dev>
In-Reply-To: <252445@nixpkgs.nixlore.dev>
References: <252445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/252445#issuecomment-1700747564
X-GitHub-Login: borg1622
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> An implementation of that will have to decide on a case-by-case base when to rewrite nested attribute-sets into key-value associations with dotted keys and when it shouldn't.

@Ma27 I got that. I think the dot paramter issue is only a minor one, not worth of big discussions.
Let's have a focus on the backslash issue which really hurts.
