From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] prosody: 0.11.13 -> 0.12.0
Date: Mon, 02 May 2022 10:50:14 +0000
Message-ID: <169802.c1114718549@nixpkgs.nixlore.dev>
In-Reply-To: <169802@nixpkgs.nixlore.dev>
References: <169802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169802#issuecomment-1114718549
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@teto

> do you mean on the lua side or nix expressions ?

On the Lua side.

> sadly yes. Let me know if I can help improve stuff or if you wanna help. I have a few ideas already about what is wrong but having external feedback would be good to know.

I pinged you mostly to make sure I did not break your setup :) I sadly do not have much experience nor interest in Lua.

I only use of it through my Prosody instance, which has been a constant pain to maintain across the years. Especially on NixOS: this software makes a lot of filesystem location assumptions :(

Thanks for your hard work, it greatly simplified this Prosody bump. Kudos <3
