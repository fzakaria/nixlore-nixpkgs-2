From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: "Option definition" is confusing
Date: Tue, 16 Aug 2022 20:57:17 +0000
Message-ID: <185234.c1217157141@nixpkgs.nixlore.dev>
In-Reply-To: <185234@nixpkgs.nixlore.dev>
References: <185234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185234#issuecomment-1217157141
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> definition

I suppose half of my gripe is the proximity of meaning in natural language. The other half is: suppose I were to ask you:

Define `services.postgresql.enable`?

Would you say "whether or not the system should run a PostgreSQL database" or `false`?

> "sections" [ -> ] attributes

:100:

I guess though in shorthand notation the whole module attrset is a config section. There's a lot not to like about shorthand modules though, but they're easily explained without extra terminology.

> config value vs. option value. [...] does it make a difference for the user?

Usually not, but `config value` may be a good alternative to `definition`. I agree that often it does not matter. Often a ~path~ is good enough: Set `services.postgresql.enable` to `true`.

> config setting

Conflicts a bit with `settings` from RFC 42 (semi-structured config file options without necessarily fully declaring everything).
Would have been good.

> result of evalModules: just "configuration".

This seems a bit too vague for the purpose of explaining module system features like `extendModules`.

> On using abbreviations

Spot on.
I'd also recommend to avoid them everywhere except small let bindings, but I guess that'd be ~OT~ off-topic.
