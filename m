From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Move options into now freeForm extraOptions
Date: Fri, 21 Jul 2023 17:25:21 +0000
Message-ID: <212430.r1541473708@nixpkgs.nixlore.dev>
In-Reply-To: <212430@nixpkgs.nixlore.dev>
References: <212430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212430#pullrequestreview-1541473708
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Merge cfg.hostName into extraOptions.trusted_domains

`services.nextcloud.extraOptions.trusted_domains = [ cfg.hostName ];` ?

Lists are additive.
