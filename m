From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] GitHub runners: configurable user, environment, and service overrides + multiple runners
Date: Tue, 08 Nov 2022 15:32:43 +0000
Message-ID: <176691.c1307407551@nixpkgs.nixlore.dev>
In-Reply-To: <176691@nixpkgs.nixlore.dev>
References: <176691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176691#issuecomment-1307407551
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> our config states:
> 
> ```
>   systemd.services.github-runner.serviceConfig.SupplementaryGroups = [
>     "docker"
>   ];
> ```
> 
> yet it stopped working

... I also did not consider that the module system will just silently ignore your config here.
