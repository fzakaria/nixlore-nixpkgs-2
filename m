From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/borgbackup: add backup job runtimeLimit option
Date: Mon, 11 Jan 2021 21:09:15 +0000
Message-ID: <100286.c758226270@nixpkgs.nixlore.dev>
In-Reply-To: <100286@nixpkgs.nixlore.dev>
References: <100286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100286#issuecomment-758226270
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would rather just add add a `serviceConfig` option that will be merged into the existing `serviceConfig`. But you can just use `systemd.services.borgbackup-job-xyz.serviceConfig.MaxRuntimeSec`.
