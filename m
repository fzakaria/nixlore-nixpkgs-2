From: "teburd" <teburd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: allow stripping gcc libraries
Date: Tue, 12 Jan 2021 16:16:02 +0000
Message-ID: <108060.c758766486@nixpkgs.nixlore.dev>
In-Reply-To: <108060@nixpkgs.nixlore.dev>
References: <108060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108060#issuecomment-758766486
X-GitHub-Login: teburd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can verify this does indeed solve the inclusion of glibc when using pkgsMusl or crossSystem x86_64-unknown-linux-musl. Of course attempting the cross compiled (aarch64-unknown-linux-musl) does not yet remove the glibc dependency as expected given the changes here
