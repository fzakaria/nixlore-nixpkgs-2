From: "DianaOlympos" <DianaOlympos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Tue, 29 Mar 2022 12:23:10 +0000
Message-ID: <166229.c1081804911@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1081804911
X-GitHub-Login: DianaOlympos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not like the idea of patching that script. If we want to patch it, it would be better to find a way forward to upstream the change to the script to make it easier to work with.

I am trying to understand what is the problem here. So the mix release generate (or get injected hopefully for reproduceability) a cookie when it generate the release. We package that and a user download it.

Is the problem that we expect a different package to use the same cookie ?
