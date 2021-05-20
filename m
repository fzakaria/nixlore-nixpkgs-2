From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/dendrite: remove
Date: Thu, 20 May 2021 18:17:47 +0000
Message-ID: <123753.c845356184@nixpkgs.nixlore.dev>
In-Reply-To: <123753@nixpkgs.nixlore.dev>
References: <123753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123753#issuecomment-845356184
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not using this currently but what about only removing on the release branch (which is not created yet afaik) and keeping in unstable?

That sounds like a good option.

> @dotlambda you should write whatever rationale you want here, and I'll add it to the commit message.

I guess something like "The options tlsKey and tlsCert are broken and fixing them might require breaking changes. Thus the module should not be included in a stable release."

> Re: LoadCredential, I'm running into the same issue as @happysalada does here [systemd/systemd#19604](https://github.com/systemd/systemd/issues/19604)

You could try rebasing your changes on https://github.com/NixOS/nixpkgs/pull/123476 and see if that works.
