From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix `nginx`-config for Nextcloud 19 and older
Date: Fri, 11 Sep 2020 14:06:57 +0000
Message-ID: <97666.c691116118@nixpkgs.nixlore.dev>
In-Reply-To: <97666@nixpkgs.nixlore.dev>
References: <97666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97666#issuecomment-691116118
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@matthiasbeyer not sure why it works now, but to test this change you'd actually have to replace the Nextcloud *module*, not the package (e.g. with `disabledModules` and `imports`).
