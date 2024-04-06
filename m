From: "wolfsprite" <wolfsprite@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cardinal: Communication error with the JACK server
Date: Sat, 06 Apr 2024 01:41:27 +0000
Message-ID: <220890.c2040848899@nixpkgs.nixlore.dev>
In-Reply-To: <220890@nixpkgs.nixlore.dev>
References: <220890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220890#issuecomment-2040848899
X-GitHub-Login: wolfsprite
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just ran into this same issue and the solution given above solved for me as well.

> > ```shell
> > function unwrap { "$(dirname $(realpath "$(which $1)"))/.$1-wrapped"; }
> >
> > unwrap Cardinal
> > ```

I was also in a nix-shell, and did not have to make any changes to default configuration. 

Also confirmed that Save->Export patches functions properly, after noticing an issue referenced above where it appeared not to be working.
