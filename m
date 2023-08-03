From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasm-bindgen-cli: 0.2.84 -> 0.2.87
Date: Thu, 03 Aug 2023 14:01:43 +0000
Message-ID: <232070.r1561177204@nixpkgs.nixlore.dev>
In-Reply-To: <232070@nixpkgs.nixlore.dev>
References: <232070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232070#pullrequestreview-1561177204
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

The `(finalAttrs: {})`-pattern might make sense here, but shouldn't matter too much for now.

Also, thanks for looking after lldap! :)

I think locally pinning the version within `lldap/default.nix` via `.override` is a good idea.
And I hope it moves the maintenance burden from you to us (lldap maintainers).
I wasn't really aware how hard those version pins are.

lgtm!

Reviewed-by: emilylange <emilylange@users.noreply.github.com>
