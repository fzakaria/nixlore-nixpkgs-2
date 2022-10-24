From: "KFearsoff" <KFearsoff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/grafana: refactor for RFC42
Date: Mon, 24 Oct 2022 14:51:57 +0000
Message-ID: <191768.c1289159929@nixpkgs.nixlore.dev>
In-Reply-To: <191768@nixpkgs.nixlore.dev>
References: <191768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191768#issuecomment-1289159929
X-GitHub-Login: KFearsoff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @KFearsoff I might be missing something, but how do I migrate
> 
> ```nix
> extraOptions = { SERVER_PROTOCOL = "h2"; };
> ```
> 
> Why is `settings.server.protocol` declared explicitly with only a subset of possible values? Shouldn't it just be a freeform type?

I have copy-pasted the old `services.grafana.protocol` definition, completely missed the fact that's there's a "h2" option as well. There's no way to do the migration you want at this point in time, and there's no reason why it should be that way. Will fix it!
