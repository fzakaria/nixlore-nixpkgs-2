From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minimal-bootstrap.kaem-minimal: remove kaem-minimal as unused
Date: Sun, 14 May 2023 17:46:12 +0000
Message-ID: <231779.c1546958374@nixpkgs.nixlore.dev>
In-Reply-To: <231779@nixpkgs.nixlore.dev>
References: <231779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231779#issuecomment-1546958374
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh while it is needed, I don't mind keeping it. My questioning it on IRC was not supposed to imply I didn't want it!

My hope is long term to have a "commuting" bootstrap, where there are many ways to get to the same result. (This works best with CA derivations, were we can literally assert that store paths the same.) So for that, who knows, maybe `kaem-minimal` would be useful?

Your call: if you still think we should get rid of it (and I suppose we rather have redundancies not in `hex0`), we can merge it.
