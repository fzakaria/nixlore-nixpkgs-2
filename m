From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/{consul-template,vault-agent}: init
Date: Tue, 25 Apr 2023 14:55:17 +0000
Message-ID: <216230.c1521936293@nixpkgs.nixlore.dev>
In-Reply-To: <216230@nixpkgs.nixlore.dev>
References: <216230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216230#issuecomment-1521936293
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh wow, a dhcpcd race condition.
Should be fixed now.

@ofborg test consul-template vault-agent
