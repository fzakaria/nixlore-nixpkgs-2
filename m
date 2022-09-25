From: "jdheyburn" <jdheyburn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] caddy: Omit `--adapter` from invocations if `null` supplied
Date: Sun, 25 Sep 2022 10:05:55 +0000
Message-ID: <153147.c1257160209@nixpkgs.nixlore.dev>
In-Reply-To: <153147@nixpkgs.nixlore.dev>
References: <153147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153147#issuecomment-1257160209
X-GitHub-Login: jdheyburn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Sohalt It's still pending review from the reviewers.

I managed to do config via Nix attributes to then convert to JSON via the below. The source is below too.

- https://github.com/jdheyburn/nixos-configs/blob/main/modules/caddy/default.nix#L118-L150
- https://github.com/NixOS/nixpkgs/issues/153142#issuecomment-1144021283
