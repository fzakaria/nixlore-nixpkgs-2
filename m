From: "m1cr0man" <m1cr0man@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] nixos/acme: Fixes for account creation and remove tmpfiles usage
Date: Fri, 29 Jan 2021 09:54:44 +0000
Message-ID: <106857.c769702897@nixpkgs.nixlore.dev>
In-Reply-To: <106857@nixpkgs.nixlore.dev>
References: <106857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106857#issuecomment-769702897
X-GitHub-Login: m1cr0man
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also, the configuration option `security.acme.certs.<name>.group` is listed in the manual. There is no hint, though, that the default isn't sufficient. The example that explicitly uses `nginx` does not set the option, either.

Glad you got sorted! This error in the docs is fixed in #100356 which hopefully I'll get merged soon.
