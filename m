From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] bintools-wrapper: support `lld`'s `-flavor` argument
Date: Mon, 15 May 2023 07:42:14 +0000
Message-ID: <231960.c1547345567@nixpkgs.nixlore.dev>
In-Reply-To: <231960@nixpkgs.nixlore.dev>
References: <231960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231960#issuecomment-1547345567
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `lld` cares about the order in which flags are passed? Other than the obvious later-flags-override-earlier flags? Why? That sounds crazy.

It makes sense to me — it completely changes how argument parsing works.  In Windows-style linking, "-flavor" wouldn't even look like a flag, right?
