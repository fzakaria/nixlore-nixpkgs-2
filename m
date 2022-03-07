From: "kaldonir" <kaldonir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/switch-to-configuration: Few minor/medium improvements
Date: Mon, 07 Mar 2022 08:44:29 +0000
Message-ID: <163069.c1060335591@nixpkgs.nixlore.dev>
In-Reply-To: <163069@nixpkgs.nixlore.dev>
References: <163069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163069#issuecomment-1060335591
X-GitHub-Login: kaldonir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Fixes https://github.com/NixOS/nixpkgs/issues/116735, so cc @kaldonir

Thank you for taking a look at this! I'm actually not 100% sure this issue still applies to the specific combination of the gitlab-runner and docker services, because in our deployments, we had enabled `systemd.services.gitlab-runner.restartIfChanged` for unrelated reasons in the meantime. But it looks like a sensible fix in any case.

We had been seeing a kind of similar issue with `.automount` and `.mount` units, though: https://github.com/NixOS/nixpkgs/issues/155485. Would that issue be resolved with these changes as well?
