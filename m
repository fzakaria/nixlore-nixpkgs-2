From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gitlab: 14.1.0 -> 14.1.1
Date: Mon, 02 Aug 2021 12:32:58 +0000
Message-ID: <131952.c890988243@nixpkgs.nixlore.dev>
In-Reply-To: <131952@nixpkgs.nixlore.dev>
References: <131952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131952#issuecomment-890988243
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> The NixOS test fails because #132295, but this is unrelated to the changes and it succeeds when removing gitlab pages from the test.

Does the test fail before this bump?
I'd prefer if we could keep the tests working. Worst case, comment out these lines in the PR here, and link to the other issue.
