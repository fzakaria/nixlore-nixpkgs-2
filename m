From: "afontaine" <afontaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Sun, 08 May 2022 04:46:10 +0000
Message-ID: <166229.c1120349408@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1120349408
X-GitHub-Login: afontaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I'm leaning towards agreeing with @yu-re-ka here as well.

_That_ being said... I would like to keep the `remote_iex` functionality intact, at least for `localhost` connections.

It's probably more correct to disable distribution stuff by default, and let users explicitly enable them though.

Does the BEAM VM _require_ a cookie? if one isn't provided, does that mean anyone can connect? If not, then I would say remove the cookie.
