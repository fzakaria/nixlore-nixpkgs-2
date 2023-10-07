From: "cafkafk" <cafkafk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ecs-agent: 1.75.3 -> 1.76.0
Date: Sat, 07 Oct 2023 06:41:04 +0000
Message-ID: <259506.r1663009626@nixpkgs.nixlore.dev>
In-Reply-To: <259506@nixpkgs.nixlore.dev>
References: <259506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259506#pullrequestreview-1663009626
X-GitHub-Login: cafkafk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I've not got anything setup to support this, so this seems fine:
```
❯ ./results/ecs-agent/bin/agent 
level=error time=2023-10-07T06:40:13Z msg="Error getting ECS instance credentials from default chain: NoCredentialProviders: no valid providers in chain. Deprecated.\n\tFor verbose messaging see aws.Config.CredentialsChainVerboseErrors" module=instancecreds_linux.go
level=info time=2023-10-07T06:40:13Z msg="Starting Amazon ECS Agent" version="1.76.0" commit="e7e9eca5"
level=info time=2023-10-07T06:40:13Z msg="Loading configuration"
```

Reviewed-by: cafkafk <cafkafk@users.noreply.github.com>
