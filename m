From: "NetaliDev" <NetaliDev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pam_mount: allow_discard not working
Date: Tue, 09 May 2023 19:53:01 +0000
Message-ID: <230920.c1540805764@nixpkgs.nixlore.dev>
In-Reply-To: <230920@nixpkgs.nixlore.dev>
References: <230920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230920#issuecomment-1540805764
X-GitHub-Login: NetaliDev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think that you are right with the missing `%(OPTIONS)` in the `cryptmount` tag.

If I have time, I'll take a closer look later this week and open a PR with a fix right away.
