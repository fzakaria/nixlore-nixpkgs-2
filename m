From: "lambdadog" <lambdadog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Elixir and Erlang RELEASE_COOKIE: let's reach consensus on what to do to fix the current mess
Date: Fri, 02 Feb 2024 06:06:03 +0000
Message-ID: <166229.c1922898019@nixpkgs.nixlore.dev>
In-Reply-To: <166229@nixpkgs.nixlore.dev>
References: <166229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166229#issuecomment-1922898019
X-GitHub-Login: lambdadog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can say that I'm no longer really available to work on this issue (and apologies for falling through on it previously), but as far as I'm aware the implementation I discussed *should* still be sound.

I am curious if anything has come from mentions of upstreaming some changes. I get the feeling that Elixir and Erlang applications weren't really designed to be distributed via a system package manager and that's the core of the issue, but I'm not sure if the teams upstream would be interested in including and maintaining changes that enable this kind of package manager distribution a bit better.
