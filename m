From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tutanota fail to start : cannot find stuff ...
Date: Mon, 17 Apr 2023 02:03:59 +0000
Message-ID: <226493.c1510586848@nixpkgs.nixlore.dev>
In-Reply-To: <226493@nixpkgs.nixlore.dev>
References: <226493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226493#issuecomment-1510586848
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Luckily it was just adding `stdenv.cc.cc.lib` to the LD_LIBRARY_PATH. From there I get a working window. Posting PR soon.
