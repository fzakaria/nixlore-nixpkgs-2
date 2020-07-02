From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bully: 1.1 -> 1.4-00
Date: Thu, 02 Jul 2020 06:07:22 +0000
Message-ID: <91386.c652803696@nixpkgs.nixlore.dev>
In-Reply-To: <91386@nixpkgs.nixlore.dev>
References: <91386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91386#issuecomment-652803696
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>   I see this change occur every once in a while... Is there a good reason
>   behind it?

Less duplication. And especially if you have forked project where you may be switching upstreams, it just means less updating.

But you "ease of reviewing" argument trumps that in my opinion. We want to remove friction, so I have reverted that part. Thanks!
