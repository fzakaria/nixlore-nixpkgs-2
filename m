From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.pwntools: Allow to use any debugger
Date: Thu, 20 Aug 2020 18:25:45 +0000
Message-ID: <95870.c677825726@nixpkgs.nixlore.dev>
In-Reply-To: <95870@nixpkgs.nixlore.dev>
References: <95870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95870#issuecomment-677825726
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Questions regarding the sanity of my packaging:
  * It feels like the `installCheckPhase` does not do anything;
  * Is it necessary to add a `pythonImportsCheck`? It looks like it's done automatically (at least that's what I read in the log - `Executing pythonImportsCheckPhase`)...
