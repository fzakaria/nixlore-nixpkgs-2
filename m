From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/generators: withRecursion: don't break attr-sets with special attrs
Date: Mon, 20 Jun 2022 07:31:58 +0000
Message-ID: <168374.c1160079530@nixpkgs.nixlore.dev>
In-Reply-To: <168374@nixpkgs.nixlore.dev>
References: <168374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168374#issuecomment-1160079530
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the record, I’m not happy with the direction the generators are taking.

Stuff like limiting recursion depth just does not belong into these functions, it should be a separate mechanism. I don’t have enough time to prevent this stuff from happening, but I’m kinda sad about it.
