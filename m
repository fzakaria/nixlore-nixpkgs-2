From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/librenms: init at 23.9.1
Date: Mon, 12 Jun 2023 10:04:41 +0000
Message-ID: <233991.c1587009828@nixpkgs.nixlore.dev>
In-Reply-To: <233991@nixpkgs.nixlore.dev>
References: <233991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233991#issuecomment-1587009828
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even for the `config.php` part a [RFC0042 style](https://github.com/NixOS/rfcs/blob/master/rfcs/0042-config-option.md) attributeset could make sense to support arbitrary options while keeping evaluation and maintenance overhead low.

Optimal would also be build-time config-checking, but I'm not sure if it would be possible to verify this is a valid  LibreNMS config inside the sandbox.
