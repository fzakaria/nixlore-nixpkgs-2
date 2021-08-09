From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tss is unable to access the tabrmd loader
Date: Mon, 09 Aug 2021 18:59:57 +0000
Message-ID: <133248.c895463649@nixpkgs.nixlore.dev>
In-Reply-To: <133248@nixpkgs.nixlore.dev>
References: <133248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133248#issuecomment-895463649
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I patched the tpm2-tss because when using tpm2 as a library, the modules would not be added up in the dlopen load path which would break modules loading.

A couple more details here: https://github.com/NixOS/nixpkgs/pull/114080
