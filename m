From: "soywod" <soywod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: himalaya: notmuch-backend not built despite feature set true
Date: Wed, 31 May 2023 15:29:26 +0000
Message-ID: <234604.c1570453718@nixpkgs.nixlore.dev>
In-Reply-To: <234604@nixpkgs.nixlore.dev>
References: <234604@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234604#issuecomment-1570453718
X-GitHub-Login: soywod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for the insightful comment! I'm just starting to do terminal
> email, so I expected that part of this problem might be my
> configuration error, hence why I shared the Nix files.

It was very useful, thank you! I was able to fix the home manager
package to support notmuch:
<https://github.com/nix-community/home-manager/compare/master...soywod:home-manager:himalaya-v0.8.0>. Once
I release the `v0.8.0` I will open the PR.

> Off-topic: for Maildir++, what client would you recommend?

Himalaya :D it supports Maildir and Maildir++. It also support
synchronization (like mbsync). If you have an IMAP account then it get
synchronized locally in a Maildir++ folder.
