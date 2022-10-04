From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust-bindgen-kernel: init at 0.56.0
Date: Tue, 04 Oct 2022 07:41:35 +0000
Message-ID: <179581.c1266533401@nixpkgs.nixlore.dev>
In-Reply-To: <179581@nixpkgs.nixlore.dev>
References: <179581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179581#issuecomment-1266533401
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rust support has now been merged upstream.  The documentation says:

> A particular version of the Rust toolchain is required. Newer versions may or may not work because the kernel depends on some unstable Rust features, for the moment.

So I think we should treat the kernel the same as Firefox and Thunderbird, which are in a similar situation.  i.e., we should try building with the latest version of Rust tools, and only repackage older versions of the tools if that runs into problems.  Once the first 6.1 rc is out, we can bump linux-testing and start trying to get Rust support working.
