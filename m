From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitHub Actions to replace grahamofborg-eval
Date: Wed, 07 Oct 2020 08:54:40 +0000
Message-ID: <99722.c704793942@nixpkgs.nixlore.dev>
In-Reply-To: <99722@nixpkgs.nixlore.dev>
References: <99722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99722#issuecomment-704793942
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can the code in ofborg to pull out package names and safely evaluate (etc) be used as is or can it be pulled out to be used in an action?

I'm not familiar with the code, so it can be factored out or rewritten, whatever is easiest.

> Also what's the plan for the chat commands e.g. @ofborg eval?

I don't see a need for those (yet?), we can just do these things given it's a trusted environment.
