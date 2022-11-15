From: "joshchngs" <joshchngs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libcxx: link correct libcxxabi version
Date: Tue, 15 Nov 2022 02:35:42 +0000
Message-ID: <201268.c1314679852@nixpkgs.nixlore.dev>
In-Reply-To: <201268@nixpkgs.nixlore.dev>
References: <201268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201268#issuecomment-1314679852
X-GitHub-Login: joshchngs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@stephank FYI I tried to pass in cctools to get an absolute path to `otool`, but it just caused horrific breakages. I didn't look into it much, but the build stdenv wasn't able to compile its test programs because the C headers were messed up.
