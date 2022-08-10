From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: interception-tools does not function whatsoever
Date: Wed, 10 Aug 2022 22:53:01 +0000
Message-ID: <185967.c1211365189@nixpkgs.nixlore.dev>
In-Reply-To: <185967@nixpkgs.nixlore.dev>
References: <185967@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185967#issuecomment-1211365189
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

looking at the package it also seems that there is no `intercept-input`, only an `intercept`. there's also a `uinput`, both of which will be available to the service. the service definition looks like it'll add all those to the path of the service, maybe it's just not logging exec failures?
