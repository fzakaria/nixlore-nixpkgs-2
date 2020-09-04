From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libjack2 doesn't cross-compile
Date: Fri, 04 Sep 2020 15:51:19 +0000
Message-ID: <96548.c687234134@nixpkgs.nixlore.dev>
In-Reply-To: <96548@nixpkgs.nixlore.dev>
References: <96548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96548#issuecomment-687234134
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@falkTX When you cross compiled, what where the `TARGET_CONFIGURE_OPTS` you were using?

The Waf hook adds `--cross-compile --cross-execute=/nix/store/j44q9fa4jg5zbwf30bpcimpw8qx816px-qemu-5.0.0/bin/qemu-arm` to the configuration options when cross compiling. I don't know anything about waf and what these are supposed to do, but it somehow doesn't recognize `--cross-compile`.
