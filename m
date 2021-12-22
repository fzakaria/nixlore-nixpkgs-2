From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: paperless-ng: unable to consume documents
Date: Wed, 22 Dec 2021 17:16:44 +0000
Message-ID: <148644.c999739363@nixpkgs.nixlore.dev>
In-Reply-To: <148644@nixpkgs.nixlore.dev>
References: <148644@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148644#issuecomment-999739363
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to fix the issue by using the document exporter, disabling the service, removing its state directory and dropping its database, re-enabling it, and importing the previously exported documents.

Seems like the state got borked somewhere by `paperless` itself, not sure why or how.
