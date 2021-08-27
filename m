From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing upgrade from 22.0.0.11 to 22.1.0.1: Updates between multiple major versions and downgrades are unsupported
Date: Fri, 27 Aug 2021 15:11:36 +0000
Message-ID: <135544.c907274792@nixpkgs.nixlore.dev>
In-Reply-To: <135544@nixpkgs.nixlore.dev>
References: <135544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135544#issuecomment-907274792
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It starts an upgrade from 22.0.0.11 to 22.0.0.11 and fails.

The logs don't seem to include the "failing" itself, perhaps it just needs a moment?

> in the configuration above I forgot to add dbtableprefix = "xtcloud_";; I've fixed that meanwhile

Does that mean that the issues from your previous comment are resolved now?

> I "manually" copied the config.php in the SWcloud (the other instance) directory /var/lib/nextcloud/config/ to the SW2cloud one and edited it fixing some different variable values.

Does that mean that you now have a second, completely fresh setup (I.e. no existing state - except the `config.php` - and no pre-existing DB state) with the same problem?

If that's the case, I'll try to reproduce considering that it must be somehow related to the `config.php` then.
