From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-bindgen: use a better drv name for fakeRustup
Date: Wed, 04 Aug 2021 10:21:12 +0000
Message-ID: <132545.c892543136@nixpkgs.nixlore.dev>
In-Reply-To: <132545@nixpkgs.nixlore.dev>
References: <132545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132545#issuecomment-892543136
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Benjamin Saunders ***@***.***> writes:

> Won't that change the name of the binary and defeat the point?

Sorry, you're absolutely right.  I forgot how writeScriptBin works.

I've pushed a new version that sets the drv name to fake-rustup, while
keeping the executable name as rustup.  Please take another look.
