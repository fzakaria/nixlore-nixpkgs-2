From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/oauth2_proxy_nginx: re-do virtualHosts option
Date: Wed, 20 Dec 2023 01:32:10 +0000
Message-ID: <192446.c1863702750@nixpkgs.nixlore.dev>
In-Reply-To: <192446@nixpkgs.nixlore.dev>
References: <192446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192446#issuecomment-1863702750
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a proper solution to protect all locations in #275541 which depends on #273234. I am going to close this PR as discussed in https://github.com/NixOS/nixpkgs/pull/255023#issuecomment-1863595697 and because I think the idea proposed here is to brittle to do mistakes and requires to many manual extra settings to work properly.
