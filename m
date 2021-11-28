From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pam: Verify /etc/pam.d/* file contents
Date: Sun, 28 Nov 2021 19:23:19 +0000
Message-ID: <146467.c981137667@nixpkgs.nixlore.dev>
In-Reply-To: <146467@nixpkgs.nixlore.dev>
References: <146467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146467#issuecomment-981137667
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Isn't a full-featured VM test a little heavy to test a bunch of generated files?

I just copied the pattern from other tests. If you know of a more light-weight way to do it (with the same kind of guarantees about testing the actually resulting files rather than an intermediate result) I'd be interested.
