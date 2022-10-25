From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_17: remove
Date: Tue, 25 Oct 2022 12:44:35 +0000
Message-ID: <185756.c1290497122@nixpkgs.nixlore.dev>
In-Reply-To: <185756@nixpkgs.nixlore.dev>
References: <185756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185756#issuecomment-1290497122
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would but github doesn't let me choose you remote for some reason.

I meant open a PR to master in this repo just for the `magnetico` change.

> You can just cherry-pick my commit into rm-go117.

No, I don't want to include it here as it's more than just a trivial bump. Also `go-bindata` is unnecessary now and can be removed.

____

> Can we go through them one by one and either update them

The only way some of them can be updated is if we send PRs upstream ourselves.

> mark them as broken
> Relying on a none buildable FOD is really brittle and not really something we should do.

I don't disagree but regardless of whatever comments we add to the file when it's marked as broken if the package still builds with the cached FOD we can't stop people from removing the broken setting.
