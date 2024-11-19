From: "smultar" <smultar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cockpit: init at 284
Date: Tue, 19 Nov 2024 12:06:19 +0000
Message-ID: <209192.c2485535706@nixpkgs.nixlore.dev>
In-Reply-To: <209192@nixpkgs.nixlore.dev>
References: <209192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209192#issuecomment-2485535706
X-GitHub-Login: smultar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I've tested your latest version and it seems to be working well. Thanks for working on this!
> > By the way, what would the proper way be to get support for managing virtual machines? Would that require a separate package to be made?
> 
> This is implemented by a third party plug-in [1]. I added the line that allows cockpit to find external plug-ins so implementing this is a matter of packaging that plug-in too and add it to `environment.systemPackages`.
> 
> [1] https://github.com/cockpit-project/cockpit-machines

I tried following this, however I'm met with an empty operating system list, when trying to create a new vm
