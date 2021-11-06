From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.ansible-runner: 2.0.2 -> 2.0.3
Date: Sat, 06 Nov 2021 15:23:59 +0000
Message-ID: <144841.c962467153@nixpkgs.nixlore.dev>
In-Reply-To: <144841@nixpkgs.nixlore.dev>
References: <144841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144841#issuecomment-962467153
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still failing on macos.

I would actually suggest disabling all the "integration" tests. Even their own CI (which they don't seem to run frequently) doesn't look like it's able to reliably make the integration tests pass https://github.com/ansible/ansible-runner/runs/3510080258?check_suite_focus=true
