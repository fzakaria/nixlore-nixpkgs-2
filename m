From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Automatically mark packages broken
Date: Wed, 03 Aug 2022 21:03:11 +0000
Message-ID: <185049.c1204480614@nixpkgs.nixlore.dev>
In-Reply-To: <185049@nixpkgs.nixlore.dev>
References: <185049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185049#issuecomment-1204480614
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I missed a thing here: 

- [ ] It should also prevent any other attrs from being marked broken by accident (due to how packages can be structured sometimes this can happen, e.g. when options are involved).

I think we could do the same as with aliases here, with a clear timestamp that's easily greppable it could make it easier to do cleanups, I guess.
