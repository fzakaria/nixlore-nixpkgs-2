From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gtkmm4: skip check on darwin
Date: Wed, 03 Aug 2022 06:55:22 +0000
Message-ID: <183983.c1203557718@nixpkgs.nixlore.dev>
In-Reply-To: <183983@nixpkgs.nixlore.dev>
References: <183983@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183983#issuecomment-1203557718
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > What was the error? Is there no easy way to fix it?
> 
> It fails to build package `xvfb-run`, which seems to work only on X environment.

We don't need xvfb-run for the test to pass on Darwin. Could you try my fix in my comment above to see if it builds on Hydra?
