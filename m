From: "JulienMalka" <JulienMalka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/ntfy.sh: use dynamic user + add defaults
Date: Wed, 31 May 2023 12:39:25 +0000
Message-ID: <234811.c1570159317@nixpkgs.nixlore.dev>
In-Reply-To: <234811@nixpkgs.nixlore.dev>
References: <234811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234811#issuecomment-1570159317
X-GitHub-Login: JulienMalka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't think there is anything wrong with this PR though. I've just deployed it to make sure it worked well.
> Are you comfortable if we merge or do you want to try something ?

Might actually be broken, test output is:
`ntfy: if attachment-cache-dir is set, base-url must also be set`
