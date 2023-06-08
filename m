From: "ncfavier" <ncfavier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] browserpass: fix dynamic loader
Date: Thu, 08 Jun 2023 22:04:47 +0000
Message-ID: <236258.c1583450593@nixpkgs.nixlore.dev>
In-Reply-To: <236258@nixpkgs.nixlore.dev>
References: <236258@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236258#issuecomment-1583450593
X-GitHub-Login: ncfavier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Broke eval on darwin](https://hydra.nixos.org/job/nixpkgs/trunk/browserpass.x86_64-darwin), where `autoPatchelfHook` isn't supported. Would be nice if ofborg could distinguish between "skipped because the package isn't available on that platform" and "skipped because the package failed to evaluate on that platform"...
