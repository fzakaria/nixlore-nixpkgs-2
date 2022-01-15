From: "ulrikstrid" <ulrikstrid@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.pyyaml: init at 5.4.1.1
Date: Sat, 15 Jan 2022 17:16:34 +0000
Message-ID: <154755.c1013719053@nixpkgs.nixlore.dev>
In-Reply-To: <154755@nixpkgs.nixlore.dev>
References: <154755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154755#issuecomment-1013719053
X-GitHub-Login: ulrikstrid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I spent a bit of time trying to make it build with python 3 but it's not trivial. The patch to make later versions of mongodb build with python3 had several thousand lines and doesn't even apply cleanly on version 4.0. Someone more knowledgeable with python is free to try.

I'll just keep rebasing this and use it myself until someone figures out how to make it work without this patch.
