From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop-beta: reinit at 6.1.0-beta.1
Date: Sun, 13 Nov 2022 21:14:05 +0000
Message-ID: <199592.c1312824065@nixpkgs.nixlore.dev>
In-Reply-To: <199592@nixpkgs.nixlore.dev>
References: <199592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199592#issuecomment-1312824065
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> it is totally doable, there are roughly a dozen places that the two files differ, and when I tried it, I came away with one derivation that was quite tricky to grok. that said, I am happy to make that happen if it is preferred, see the following diff for more context:

The difference is almost only "Signal" and "Signal Beta" and the download URL. This can be easily achieved with one variable and a condition. If this should happen, then not with two fully duplicated files.

But IMO we do not need this at all. Signal releases fairly often and must be updated regularly unlike other software which sometimes takes years to release a new version where a beta variant is justified.
