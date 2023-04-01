From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] proxmox-backup-client: 2.2.1 -> 2.4.1; add man-pages and shell completions
Date: Sat, 01 Apr 2023 06:32:36 +0000
Message-ID: <215812.r1367818759@nixpkgs.nixlore.dev>
In-Reply-To: <215812@nixpkgs.nixlore.dev>
References: <215812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215812#pullrequestreview-1367818759
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Thanks a lot!

I couldn't find the first two patches origin for sure. Are they coming from Arch? Is this something part of the next release? I can't find them anywhere else.

It's usually preferable to either fetch them from their source, either point to their source in a comment.

That being said, let's not bikeshed this to death. The first one vendor some Rust dependencies, the second one disables some man pages build. It doesn't seem dodgy to me. LGTM.

Trusting @cofob's judgement for the rest. Merging.

-----------------
Result of `nixpkgs-review pr 215812` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- proxmox-backup-client

Reviewed-by: picnoir <picnoir@users.noreply.github.com>
