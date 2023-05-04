From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] forgejo: 1.19.2-0 -> 1.19.3-0
Date: Thu, 04 May 2023 09:29:11 +0000
Message-ID: <229741.c1534395827@nixpkgs.nixlore.dev>
In-Reply-To: <229741@nixpkgs.nixlore.dev>
References: <229741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229741#issuecomment-1534395827
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the `security` label for now.

Deployed it to my instance in the meantime.
I can confirm everything seems to work fine. I can also confirm the single and only bug fix listed in the changelog did in fact, fix the issue:

> [Allow user that are not signed in to browse the tag list](https://codeberg.org/forgejo/forgejo/commit/e76b3f72b23bf778a562682d829744451b27d615). Requiring users to be signed in to view the tag list was a regression introduced in Forgejo v1.19.2-0.
