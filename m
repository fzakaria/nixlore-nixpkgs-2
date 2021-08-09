From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tpm2-tss is unable to access the tabrmd loader
Date: Mon, 09 Aug 2021 22:47:57 +0000
Message-ID: <133248.c895601131@nixpkgs.nixlore.dev>
In-Reply-To: <133248@nixpkgs.nixlore.dev>
References: <133248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133248#issuecomment-895601131
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha!

So the issue would be that tabmd tries to look up libtss2-tcti-tabrmd.so and this is provided by tpm2-abrmd. I completely missed that.
