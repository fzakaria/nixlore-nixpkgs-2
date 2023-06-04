From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] capnproto-rust: init at 0.17.1
Date: Sun, 04 Jun 2023 01:11:58 +0000
Message-ID: <235861.c1575305412@nixpkgs.nixlore.dev>
In-Reply-To: <235861@nixpkgs.nixlore.dev>
References: <235861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235861#issuecomment-1575305412
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

you should be able to use `fetchCrate` as a source to avoid vendoring Cargo.lock
