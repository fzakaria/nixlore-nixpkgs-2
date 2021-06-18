From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Contributing packages with missing dependencies
Date: Fri, 18 Jun 2021 19:30:30 +0000
Message-ID: <127372.c864234676@nixpkgs.nixlore.dev>
In-Reply-To: <127372@nixpkgs.nixlore.dev>
References: <127372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127372#issuecomment-864234676
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding or updating dependencies of the actual package the PR intends to add is fine. Just make sure you split them into commits and follow the contributing guidelines (i.e. "foo: init at 4.2.0", "bar: init at 13.37" etc.). A PR should be a package that accomplishes a certain goal and every commit inside it should be one step towards that goal.

Probably better to ask things like these in Discourse or Matrix.
