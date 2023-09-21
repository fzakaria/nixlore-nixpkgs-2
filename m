From: "spacekitteh" <spacekitteh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] opentelemetry-collector-contrib: 0.78.0 -> 0.87.0
Date: Thu, 21 Sep 2023 00:44:08 +0000
Message-ID: <255969.c1728601030@nixpkgs.nixlore.dev>
In-Reply-To: <255969@nixpkgs.nixlore.dev>
References: <255969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255969#issuecomment-1728601030
X-GitHub-Login: spacekitteh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also why are you removing `CGO_ENABLED = 0;`? We've had issues in the past when we've not had this set and that README item still requires it to be disabled AKA what we have so I don't think that position has changed
> 
> CC: @uri-canva

`nixpkgs-review` didn't pass the inbuilt tests with that set, due to the gosqlite3 (I think?) package dependency requiring it.

I haven't actually tested it sending my own telemetry, though.
