From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signalbackup-tools: fix x86_64-darwin build
Date: Sat, 25 Mar 2023 16:50:18 +0000
Message-ID: <223094.r1357864859@nixpkgs.nixlore.dev>
In-Reply-To: <223094@nixpkgs.nixlore.dev>
References: <223094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223094#pullrequestreview-1357864859
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

`nix-env -qa --json --file . --arg config '{ allowAliases = false; }'` succeeds with this change.

Reviewed-by: cole-h <cole-h@users.noreply.github.com>
