From: "erikarvstedt" <erikarvstedt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/paperless: use toShellVars for paperless-manage
Date: Sun, 09 Jul 2023 14:04:01 +0000
Message-ID: <242275.c1627725477@nixpkgs.nixlore.dev>
In-Reply-To: <242275@nixpkgs.nixlore.dev>
References: <242275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242275#issuecomment-1627725477
X-GitHub-Login: erikarvstedt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> should include the added docs from 

The env of the `manage` script must equal the env of the services. This is the default, expected case and thus needs no extra comment.
