From: "tie" <tie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildGo{Module,Package}: fix precedence for or operator
Date: Fri, 17 Mar 2023 11:55:43 +0000
Message-ID: <194222.c1473720885@nixpkgs.nixlore.dev>
In-Reply-To: <194222@nixpkgs.nixlore.dev>
References: <194222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194222#issuecomment-1473720885
X-GitHub-Login: tie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now that I look at this again, `args.configurePhase`, `args.buildPhase` also have this bug.
