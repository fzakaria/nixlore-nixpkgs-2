From: "afh" <afh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] got: 0.77 -> 0.78
Date: Sat, 05 Nov 2022 12:27:39 +0000
Message-ID: <199469.c1304537377@nixpkgs.nixlore.dev>
In-Reply-To: <199469@nixpkgs.nixlore.dev>
References: <199469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199469#issuecomment-1304537377
X-GitHub-Login: afh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reporting @bobby285271 :pray:

There is [a comment by @abathur](https://github.com/NixOS/nixpkgs/issues/154203#issuecomment-1013933110) on issue #154203 stating that:

> it seems like the SDK version is biting us again a bit on making this jump. […] seeing missing symbol failures for open_memstream (on x86_64-darwin, at least) from https://github.com/tpoechtrager/cctools-port/commit/86cf74fd50016550703435302c33c17474759666

For what it's worth: I'm able to reproduce the build issue locally myself, but do not know how to address it.
