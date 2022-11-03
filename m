From: "ivan" <ivan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] curl-impersonate: init at 0.5.4 and replace curl-impersonate-bin
Date: Thu, 03 Nov 2022 04:32:06 +0000
Message-ID: <194310.c1301629643@nixpkgs.nixlore.dev>
In-Reply-To: <194310@nixpkgs.nixlore.dev>
References: <194310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194310#issuecomment-1301629643
X-GitHub-Login: ivan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We don't actually have a rule that all de-vendorable dependencies must be de-vendored in https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md or https://nixos.org/manual/nixpkgs/stable/#reviewing-contributions-new-packages. (And of course we have a lot of things e.g. Rust programs where we don't even attempt to use something other than what is specified in the lock file.)

This is also already much better than curl-impersonate-bin, and it would be preferable to replace it before 22.11 is released.
