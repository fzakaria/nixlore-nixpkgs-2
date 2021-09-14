From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsigcxx: 2.10.6 -> 3.0.7
Date: Tue, 14 Sep 2021 15:11:33 +0000
Message-ID: <137479.c919245665@nixpkgs.nixlore.dev>
In-Reply-To: <137479@nixpkgs.nixlore.dev>
References: <137479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137479#issuecomment-919245665
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now we have libsigcxx (3.0.7) and libsigcxx30 (also 3.0.7) backed by two seperate files. This was probably not the intention?
Also some packages take libsigcxx as input but fail with 3.x.
