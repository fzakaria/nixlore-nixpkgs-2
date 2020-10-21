From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: fix qemu_test being used in normal VMs
Date: Wed, 21 Oct 2020 14:35:02 +0000
Message-ID: <101246.c713622786@nixpkgs.nixlore.dev>
In-Reply-To: <101246@nixpkgs.nixlore.dev>
References: <101246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101246#issuecomment-713622786
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like that line can simply be removed, since the test package is already being configured by test-instrumentation.
