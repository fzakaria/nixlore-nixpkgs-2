From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab: Always restart gitlab.service
Date: Thu, 25 Mar 2021 21:28:29 +0000
Message-ID: <117261.c807524180@nixpkgs.nixlore.dev>
In-Reply-To: <117261@nixpkgs.nixlore.dev>
References: <117261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117261#issuecomment-807524180
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't see any outage on multiple GitLab systems running Puma and GitLab 13.9.4, so I can't comment on this. If anyone else confirms the issue we can probably merge it, but I would still wonder why I'm not seeing the issue, and what kills your Puma main process (because it's probably not the _worker_ killer).
