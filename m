From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/haproxy: allow to specify haproxy package
Date: Sun, 30 Jul 2023 19:30:21 +0000
Message-ID: <246181.c1657248001@nixpkgs.nixlore.dev>
In-Reply-To: <246181@nixpkgs.nixlore.dev>
References: <246181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246181#issuecomment-1657248001
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The module also uses the "haproxy" user currently, it would be better to use Systemd's DynamicUser for this. Should I change this as well?
