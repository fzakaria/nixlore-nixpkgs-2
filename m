From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/postgresql: replace extraConfig option with settings option
Date: Fri, 11 Sep 2020 11:57:16 +0000
Message-ID: <95880.c691050417@nixpkgs.nixlore.dev>
In-Reply-To: <95880@nixpkgs.nixlore.dev>
References: <95880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95880#issuecomment-691050417
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that users with existing nixos configurations may resent this as a gratuitous change providing no benefit to them, especially if they need to modify multiple services, or if option merging semantics change. Just my 2c.

I would highly encourage you to express your opinions on this in the https://github.com/NixOS/rfcs/pull/42 thread. The more feedback an RFC gets (constructive criticism included) the better the end result.

> Should the postgesql settings option support nested attrsets? E.g.

I'm not much of a `postgresql` user. I was unaware that such options existed. Documentation should be updated to reflect this and explain values like that should be quoted, like so:
```
services.postgresql.settings."auto_explain.log_min_duration" = "5s";
```

As a `postgresql` user would you have any motivation to contribute to this module by enhancing the documentation?
