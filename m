From: "gleber" <gleber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildRebar3: use `rebar3 bare compile`
Date: Tue, 11 May 2021 21:47:28 +0000
Message-ID: <122633.c839201978@nixpkgs.nixlore.dev>
In-Reply-To: <122633@nixpkgs.nixlore.dev>
References: <122633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122633#issuecomment-839201978
X-GitHub-Login: gleber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlesl There were some packages in nixpkgs which used to use `compilePorts` flag and which did not have properly configured hooks for calls into `pc`. I do not remember which one it was though.
