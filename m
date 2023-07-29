From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/gitea-actions-runner: settings option to configure daemon
Date: Sat, 29 Jul 2023 09:27:11 +0000
Message-ID: <243252.c1656682910@nixpkgs.nixlore.dev>
In-Reply-To: <243252@nixpkgs.nixlore.dev>
References: <243252@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243252#issuecomment-1656682910
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please refactor `services.gitea-actions-runner.instances.<name>.labels` to use `runner.labels = []` in the new `config.yaml` instead.
Thank you
