From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [staging-next] rustc: don't strip bootstrap on darwin
Date: Wed, 19 Oct 2022 23:00:16 +0000
Message-ID: <196815.c1284659719@nixpkgs.nixlore.dev>
In-Reply-To: <196815@nixpkgs.nixlore.dev>
References: <196815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196815#issuecomment-1284659719
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested and working on x86_64-darwin. Ofborg timed out on aarch64-darwin, but it looks like it proceeded past the parts where staging-next is currently erroring.
