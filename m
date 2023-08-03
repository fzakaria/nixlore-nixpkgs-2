From: "luochen1990" <luochen1990@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitlab-runner docker executor broken since golang 1.20.6
Date: Thu, 03 Aug 2023 11:52:41 +0000
Message-ID: <245365.c1663845564@nixpkgs.nixlore.dev>
In-Reply-To: <245365@nixpkgs.nixlore.dev>
References: <245365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245365#issuecomment-1663845564
X-GitHub-Login: luochen1990
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit


> Pass `host` to your docker runner in `config.toml`:
>
> ```
> [[runners]]
> ...
> [runners.docker]
> ...
> host = "tcp://127.0.0.1:2375"
> ```
@codec Is this about this option: `services.gitlab-runner.services.<name>.dockerExtraHosts` ?  or how can I add nixos config to workaround?
