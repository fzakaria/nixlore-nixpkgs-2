From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python39Packages.cypari2: 2.1.1 -> 2.1.2
Date: Tue, 02 Mar 2021 18:57:49 +0000
Message-ID: <114815.c789136401@nixpkgs.nixlore.dev>
In-Reply-To: <114815@nixpkgs.nixlore.dev>
References: <114815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114815#issuecomment-789136401
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that if we take this update, we have to patch sage https://git.sagemath.org/sage.git/commit?id=b9aadfd08e81d74ca7c229bb80eb853b592887d0 (https://trac.sagemath.org/ticket/31029). I'd rather wait until sage is not broken on master (#114747) to do this. See also #103810.
