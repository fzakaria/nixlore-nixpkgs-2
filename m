From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-dendrite: init at 0.3.11
Date: Wed, 05 May 2021 08:56:29 +0000
Message-ID: <109561.c832528561@nixpkgs.nixlore.dev>
In-Reply-To: <109561@nixpkgs.nixlore.dev>
References: <109561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109561#issuecomment-832528561
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> They are not required but it seems like in this case it would have been rather easy to copy them from Synapse's.

Yes, sadly this was not the case as the python SDK used by those tests is fairly [abandoned](https://github.com/matrix-org/matrix-python-sdk). Matrix-nio, which I used for the new test, supports dendrite (as of tonight) and probably should be preferred for testing all matrix-servers going forward.
