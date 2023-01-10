From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cachix-agent: disable restartIfChanged
Date: Tue, 10 Jan 2023 10:35:30 +0000
Message-ID: <209884.c1377050513@nixpkgs.nixlore.dev>
In-Reply-To: <209884@nixpkgs.nixlore.dev>
References: <209884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209884#issuecomment-1377050513
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a bug in the locking logic, thanks for the report: https://github.com/cachix/cachix/issues/493
