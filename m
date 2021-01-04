From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use gcc9 for x86_32
Date: Mon, 04 Jan 2021 16:47:17 +0000
Message-ID: <108401.c754085899@nixpkgs.nixlore.dev>
In-Reply-To: <108401@nixpkgs.nixlore.dev>
References: <108401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108401#issuecomment-754085899
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd ignore it, as it clearly seems a false-positive warning.  We get it on x86_64 as well if we drop `-flto` in there as well.
