From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mailman: don't leak MAILMAN_REST_API_PASS into the store
Date: Thu, 28 Jul 2022 11:50:41 +0000
Message-ID: <182261.rc932119308@nixpkgs.nixlore.dev>
In-Reply-To: <182261.patch.db9937b57823@nixpkgs.nixlore.dev>
References: <182261@nixpkgs.nixlore.dev> <182261.patch.db9937b57823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182261#discussion_r932119308
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/mailman.nix b/nixos/modules/services/mail/mailman.nix
> @@ -383,6 +395,11 @@ in {
>        with open('/var/lib/mailman-web/settings_local.json') as f:

I didn't really get to this on time; isn't settings_local.json perfectly suited for this use case?
