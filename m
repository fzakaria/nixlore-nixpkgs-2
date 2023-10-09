From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixosTests.forgejo: Cover forgejo-actions-runner registration
Date: Mon, 09 Oct 2023 18:27:11 +0000
Message-ID: <259856.c1753463048@nixpkgs.nixlore.dev>
In-Reply-To: <259856@nixpkgs.nixlore.dev>
References: <259856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259856#issuecomment-1753463048
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

Have you tested anything besides the registration?

Last time I checked, the `forgejo-actions-runner` tried to wrap all `:host` labels in lxc, in a way that is simply not supported by `services.gitea-actions-runner`.

Additionally, both `gitea-actions-runner` and `forgejo-actions-runner` hardcode FHS paths (while upstream `act` doesn't).
