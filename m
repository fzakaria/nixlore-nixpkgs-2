From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/nginx: allow per-vhost SSL config
Date: Mon, 25 Jul 2022 19:38:52 +0000
Message-ID: <181478.c1194535562@nixpkgs.nixlore.dev>
In-Reply-To: <181478@nixpkgs.nixlore.dev>
References: <181478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181478#issuecomment-1194535562
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How does having these settings in both the `http` and a `server` block interact? Do they get overwritten? Appended?

I am fairly sure (but not 100% certain) that, at least for these settings, the `server` level overrides the `http` level.
