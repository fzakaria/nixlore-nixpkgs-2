From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/security/wrappers: use musl rather than glibc and explicitly unset insecure env vars
Date: Thu, 05 Oct 2023 21:08:15 +0000
Message-ID: <259039.c1749645976@nixpkgs.nixlore.dev>
In-Reply-To: <259039@nixpkgs.nixlore.dev>
References: <259039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/259039#issuecomment-1749645976
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should this module behaviour have a NixOS option, so that if it unexpectedly breaks something, users can turn it off?

More options = more things that have to be kept in mind when modifying the wrappers, which is not good for a security-critical component.  If it unexpectedly breaks something, we can fix it.
