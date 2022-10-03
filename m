From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] terraform-providers: add passthru.updateScript
Date: Mon, 03 Oct 2022 22:46:09 +0000
Message-ID: <190929.c1266152755@nixpkgs.nixlore.dev>
In-Reply-To: <190929@nixpkgs.nixlore.dev>
References: <190929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190929#issuecomment-1266152755
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://r.ryantm.com/log/terraform-providers.ibm/2022-10-01.log

Not sure why it failed, works with `maintainers/scripts/update.nix`.

That the bot only tried the update because it found it on repology is unexpected, thought it would go through all of `terraform-providers.*` and create PRs for any that ran the `updateScript` successfully.
