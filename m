From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pleroma 2.5.1 crashes at startup
Date: Tue, 28 Mar 2023 14:17:13 +0000
Message-ID: <223518.c1486982452@nixpkgs.nixlore.dev>
In-Reply-To: <223518@nixpkgs.nixlore.dev>
References: <223518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223518#issuecomment-1486982452
X-GitHub-Login: picnoir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems like the right libcrypt gets loaded (the one coming from unstable). I'm not sure what's happening here, I'm really not a Elixir/Erlang expert, sorry.

I guess your best bet might be looking at the Elixir/OTP docs and see if there's a way to make this DSO loader more chatty.

Maybe strac-ing the process might show what the OTP is exactly trying to do before crashing.
