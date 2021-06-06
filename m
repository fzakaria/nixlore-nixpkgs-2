From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Mix release closure size
Date: Sun, 06 Jun 2021 09:05:40 +0000
Message-ID: <125885.c855365361@nixpkgs.nixlore.dev>
In-Reply-To: <125885@nixpkgs.nixlore.dev>
References: <125885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125885#issuecomment-855365361
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also just to make sure, this is how I tested that the bcrypt.so binary was stripped
`objdump --syms bcrypt_nif.so | grep debug` (yields nothing)
just in case it wasn't the right way.
