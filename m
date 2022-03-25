From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/pam: add pwquality
Date: Fri, 25 Mar 2022 15:51:42 +0000
Message-ID: <158513.c1079161662@nixpkgs.nixlore.dev>
In-Reply-To: <158513@nixpkgs.nixlore.dev>
References: <158513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158513#issuecomment-1079161662
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

new libpwquality with pam (from https://github.com/NixOS/nixpkgs/pull/161652) now merged so rebased. I'll undraft this now

I'm thinking maybe the pwquality config should be moved from `security.pam.pwquality` just to `security.pwquality` ?
Or maybe we keep it specific if we can force the pam module to just use the config generated for it and not read `/etc/security/pwquality.conf` ?

open to thoughts here
