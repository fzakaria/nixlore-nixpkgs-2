From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/noisetorch: init
Date: Fri, 05 Mar 2021 19:34:29 +0000
Message-ID: <114015.c791635157@nixpkgs.nixlore.dev>
In-Reply-To: <114015@nixpkgs.nixlore.dev>
References: <114015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114015#issuecomment-791635157
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Well, there're some steps on the NoiseTorch wiki that create user service: https://github.com/lawl/NoiseTorch/wiki/Start-automatically-with-Systemd
> Didn't try them though. And since you're creating a wrapper with cap_sys_resource then no root privileges are needed for the service.

They don't seem to recommend it though. And for my user case starting it manually is ok.

I think if someone wants to run it as a service, they can either create them themselves or do it later in another PR.
