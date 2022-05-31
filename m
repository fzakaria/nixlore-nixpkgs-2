From: "Madouura" <Madouura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: fix PATH for mount script
Date: Tue, 31 May 2022 04:04:13 +0000
Message-ID: <175548.c1141644630@nixpkgs.nixlore.dev>
In-Reply-To: <175548@nixpkgs.nixlore.dev>
References: <175548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175548#issuecomment-1141644630
X-GitHub-Login: Madouura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should be using https://github.com/koverstreet/bcachefs-tools/tree/master/rust-src/mount instead, as NixOS supports Rust, and this is the recommended way to do things.
And if we're going this far, we might as well change the bcachefs boot process to use it as well.
