From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] writePSQLFile: init
Date: Fri, 16 Sep 2022 08:54:50 +0000
Message-ID: <191090.c1249103921@nixpkgs.nixlore.dev>
In-Reply-To: <191090@nixpkgs.nixlore.dev>
References: <191090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191090#issuecomment-1249103921
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any other use cases you can think of?

I'm the grumpy old that doesn't want children to have fun :)

Usually, the best is to start with the use cases, and then extract the common functions. That way, we don't end up with a super large API surface that is unmaintained. For example you could add is as a local function in the other PR.
