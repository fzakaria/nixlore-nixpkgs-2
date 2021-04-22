From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/users-groups: check format of passwd entries
Date: Thu, 22 Apr 2021 13:18:08 +0000
Message-ID: <119944.c824833876@nixpkgs.nixlore.dev>
In-Reply-To: <119944@nixpkgs.nixlore.dev>
References: <119944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119944#issuecomment-824833876
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I kinda wish there was a good way to write unit tests for small
> functions like this. Or maybe there is and I don't know about it?

There's lib.runTests, but I don't know where we'd expose an attribute
for a test for this in a way that a full test run would pick it up.
