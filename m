From: "McSinyx" <McSinyx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mepo: 0.4.2 -> 1.0
Date: Fri, 14 Oct 2022 08:47:17 +0000
Message-ID: <195416.c1278690981@nixpkgs.nixlore.dev>
In-Reply-To: <195416@nixpkgs.nixlore.dev>
References: <195416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195416#issuecomment-1278690981
X-GitHub-Login: McSinyx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overriding scripts is an intended use case AFAICT.  I've yet to use mepo
extensively enough to need it, but it's immensely useful in Sxmo.

IIUC the problem here is with menu fallback, which is to be deprecated
in favor of defaulting to zenity: https://todo.sr.ht/~mil/mepo-tickets/46
