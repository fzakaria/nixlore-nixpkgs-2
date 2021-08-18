From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/73] nixos/sourcehut: updates, fixes, hardening
Date: Wed, 18 Aug 2021 15:47:11 +0000
Message-ID: <133984.c901224997@nixpkgs.nixlore.dev>
In-Reply-To: <133984@nixpkgs.nixlore.dev>
References: <133984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133984#issuecomment-901224997
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pushed some work to enable the sharing of a single Redis database for all webhooks and other Celery workers. And some more work to fix/improve the nginx integration.

**WARNING:** turns out using a single Redis database is currently not supported by Sourcehut. I have begun to see if I can make it so with minimal patching to Sourcehut, but it's work-in-progress. In the meantime do not test this PR with a single Redis database please
