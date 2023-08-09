From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Wed, 09 Aug 2023 16:01:13 +0000
Message-ID: <217768.c1671708413@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1671708413
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Anyone else care to comment @sleiner or @06kellyjac ? What is the working solution now?

I tried to create an overlay as suggested in the PR, but it did not work. I get `error: function 'anonymous lambda' called with unexpected argument 'pluginsDir'` ... similarly if I try to make my own `let ... in` block, I cannot access the pluginsDir attribute.

If no one comments, I'll be opening a new issue.
