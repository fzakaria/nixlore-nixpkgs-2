From: "AmandaCameron" <AmandaCameron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psautohint-2.4.0 broken on x86_64
Date: Fri, 24 Mar 2023 12:59:55 +0000
Message-ID: <213854.c1482759162@nixpkgs.nixlore.dev>
In-Reply-To: <213854@nixpkgs.nixlore.dev>
References: <213854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213854#issuecomment-1482759162
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I filed a PR (#222731) to just disable that test, and now another, as it seems to be intermittently failing. It appears [to be noted as flaky](https://github.com/adobe-type-tools/afdko/issues/1678) in their issue tracker, so I see no reason we shouldn't just disable it so that it can build always in nixos.
