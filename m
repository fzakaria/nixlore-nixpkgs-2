From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/caddy: introduce several new options
Date: Tue, 30 Nov 2021 04:30:24 +0000
Message-ID: <147973.rc758922663@nixpkgs.nixlore.dev>
In-Reply-To: <147973.rc758918232@nixpkgs.nixlore.dev>
References: <147973@nixpkgs.nixlore.dev> <147973.rc758918232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147973#discussion_r758922663
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/caddy/default.nix b/nixos/modules/services/web-servers/caddy/default.nix
> @@ -200,13 +268,19 @@ in
>          group = cfg.group;

I was running `caddy` as `DynamicUser` for a while with success. We might need to consider a few special cases, but it should *probably* work.
