From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cargo-llvm-cov: init at 0.5.0
Date: Mon, 24 Oct 2022 02:40:59 +0000
Message-ID: <197453.c1288334298@nixpkgs.nixlore.dev>
In-Reply-To: <197453@nixpkgs.nixlore.dev>
References: <197453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197453#issuecomment-1288334298
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is because Cargo skips the fixture directories when packing for publishing, since it thinks they're unrelated crates.

I'd love to reopen this, but...
https://user-images.githubusercontent.com/78392041/197438099-9f389b5c-fc31-45fa-9ba6-3843146617eb.png
