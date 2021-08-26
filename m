From: "chisui" <chisui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Rustup requires wrong libc version
Date: Thu, 26 Aug 2021 15:15:31 +0000
Message-ID: <135714.c906502723@nixpkgs.nixlore.dev>
In-Reply-To: <135714@nixpkgs.nixlore.dev>
References: <135714@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/135714#issuecomment-906502723
X-GitHub-Login: chisui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the vscode plugin relies on rustup directly. Maybe I can create a shim.

---

It turns out, you can simply set `"rust-client.disableRustup": true` and use `rustc`, `cargo` and `rls` as is.
