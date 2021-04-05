From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nginx: set "recommended" proxy timeouts to 60s
Date: Mon, 05 Apr 2021 03:25:32 +0000
Message-ID: <118443.c813160715@nixpkgs.nixlore.dev>
In-Reply-To: <118443@nixpkgs.nixlore.dev>
References: <118443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118443#issuecomment-813160715
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Yeah 90 seconds is crazy high. Even 60 is a bit high... but maybe that is an opinionated statement based on some terrible personal experiences 😄
> 
> LGTM 👍

Agreed. Under normal circumstances those should be 5 to 10 seconds and upstream_keep_alive can be 90 seconds.
Thats why I created #118521 to easily change them.
