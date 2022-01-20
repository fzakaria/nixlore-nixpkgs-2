From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Thu, 20 Jan 2022 17:58:25 +0000
Message-ID: <155522.c1017771143@nixpkgs.nixlore.dev>
In-Reply-To: <155522@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#issuecomment-1017771143
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've changed the type to allow a trailing `\n` and to trim it during the merge function.

That the merge function is called even when the option is set once is counter-intuitive but after some reading it seems to be true and used a lot by other types.
