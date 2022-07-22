From: "veehaitch" <veehaitch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nixos/github-runner: add support for ephemeral and PAT registrations
Date: Fri, 22 Jul 2022 09:11:04 +0000
Message-ID: <182189.c1192357256@nixpkgs.nixlore.dev>
In-Reply-To: <182189@nixpkgs.nixlore.dev>
References: <182189@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182189#issuecomment-1192357256
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> `services.github-runner.replace = true;` is set, so this _should_ continue to work.

Thanks for testing! Yes, this should continue to work. Did you just set `services.github-runner.ephemeral = true`?
