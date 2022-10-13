From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] postgresql_15: init at 15.0
Date: Thu, 13 Oct 2022 20:29:55 +0000
Message-ID: <195825.c1278146148@nixpkgs.nixlore.dev>
In-Reply-To: <195825@nixpkgs.nixlore.dev>
References: <195825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195825#issuecomment-1278146148
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made the decision to not change the default postgres version here as I am not one of the maintainers and do not know what the release process should be. For reference, in Elixir and Erlang, we chose to not make the latest version the default immediately on release. At least that is what it used to be when I was a bit more active.

If the maintainers would like for me to bump the default postgres version, I would be more than happy to make that modification.
