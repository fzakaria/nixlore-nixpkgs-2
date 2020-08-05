From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add github action to wait for ofborg
Date: Wed, 05 Aug 2020 06:36:49 +0000
Message-ID: <93581.c669009739@nixpkgs.nixlore.dev>
In-Reply-To: <93581@nixpkgs.nixlore.dev>
References: <93581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93581#issuecomment-669009739
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > It could check for a specific eval, but to be honest before we do this we rather should consider making the eval job a required check...
> 
> Should we disable the actions for now until we get the required checks working?
> 
> The timeout job is a nice workaround but I think the drawbacks may be outweighing the benefits of having it just for the editorconfig check.

This is a problem with or without github actions. If someone triggers ofborg build it will mark the build as green. I don't see how this is worth than the status quo. In fact having github actions increases seeing the absence of ofborg runs. If ofborg is down for example github actions would still mark the build as failed. So just having the `Waiting for ofborg` action provides value on its own.
