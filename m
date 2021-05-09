From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatty: init at 0.3.2
Date: Sun, 09 May 2021 19:25:58 +0000
Message-ID: <122373.c835869161@nixpkgs.nixlore.dev>
In-Reply-To: <122373@nixpkgs.nixlore.dev>
References: <122373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122373#issuecomment-835869161
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For phosh/mobile usage, it might be good to include chatty with purple-mm-sms as a default package in the phosh module. Perhaps that can be saved for a future PR.

I was thinking of adding all supported plugins to the `plugins` list by default. If we add chatty to phosh's default packages, this would be especially nice because changing the plugins would require using an overlay rather than adding `chatty.override { plugins = ...; }` to `systemPackages`.
