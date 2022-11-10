From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] teensy-loader-cli: 2.1+unstable=2021-04-10 -> 2.2
Date: Thu, 10 Nov 2022 17:24:38 +0000
Message-ID: <198461.c1310636065@nixpkgs.nixlore.dev>
In-Reply-To: <198461@nixpkgs.nixlore.dev>
References: <198461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198461#issuecomment-1310636065
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pushed. Why is hardcoding the name preferred BTW?

`pname` rarely changes (if it ever changes), so there is no tangible reason to use it as a parameter. 

Indeed, a change of pname is usually a fork, therefore it is easier to start an expression from scratch instead of treating them as "almost equal".

On the extreme opposite, `version` changes a lot, so it is way useful to parameterize it.
