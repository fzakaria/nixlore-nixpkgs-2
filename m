From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: omit adding `-D_FORTIFY_SOURCE` if it would cause redefinition
Date: Sat, 29 Jul 2023 20:18:27 +0000
Message-ID: <246067.c1656871822@nixpkgs.nixlore.dev>
In-Reply-To: <246067@nixpkgs.nixlore.dev>
References: <246067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246067#issuecomment-1656871822
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I would generally support overriding upstream for hardening, especially since I expect most of these in practice are opting *in* to hardening rather than out and we can `hardeningDisable` for the rest.

(In other words I think "adding `-U_FORTIFY_SOURCE -D_FORTIFY_SOURCE=3` to the end" is my preferred solution.)
