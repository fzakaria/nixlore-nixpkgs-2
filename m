From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/fail2ban: Remove `reloadIfChanged = true`
Date: Thu, 17 Jun 2021 07:57:30 +0000
Message-ID: <127063.c863019324@nixpkgs.nixlore.dev>
In-Reply-To: <127063@nixpkgs.nixlore.dev>
References: <127063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127063#issuecomment-863019324
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Izorkin The problem seemed to be that you can't run `fail2ban-server reload` with a different version than the one already running, so that wouldn't fix it.
