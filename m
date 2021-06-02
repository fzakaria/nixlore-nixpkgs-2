From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Explicitly require Polkit in the libvirtd module in the form of an assertion
Date: Wed, 02 Jun 2021 23:12:04 +0000
Message-ID: <94926.c853441130@nixpkgs.nixlore.dev>
In-Reply-To: <94926@nixpkgs.nixlore.dev>
References: <94926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94926#issuecomment-853441130
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since [libvirtd supports multiple authentication schemes](https://libvirt.org/auth.html#ACL_server_config) this doesn't seem like a correct change to me. We probably should add an option choosing the authentication scheme (as opposed of handling it via `extraConfig` solely) additionally, so we can factor it in in the assert.
