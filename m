From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] environment.nix: Split "less -R" into PAGER and LESS
Date: Mon, 03 May 2021 22:05:35 +0000
Message-ID: <110960.c831564685@nixpkgs.nixlore.dev>
In-Reply-To: <110960@nixpkgs.nixlore.dev>
References: <110960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110960#issuecomment-831564685
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was told in the #bash channel that relying on word-splitting causes no end of trouble. Hence the solution here. Note that I did at first intend to simply fix nb but was discouraged by the people who frequent that channel (I assumed they know what they're talking about).

Doesn't `eval` do parameter expansion? So now you might end up with a file path that is no longer properly quoted?
