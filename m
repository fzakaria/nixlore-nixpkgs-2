From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sentencepiece: remove static library from the output
Date: Mon, 09 Nov 2020 12:56:59 +0000
Message-ID: <99645.c723995869@nixpkgs.nixlore.dev>
In-Reply-To: <99645@nixpkgs.nixlore.dev>
References: <99645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99645#issuecomment-723995869
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I will close this PR for the time being, using sentencepiece as a shared library can currently lead to issues:

https://github.com/google/sentencepiece/issues/579
