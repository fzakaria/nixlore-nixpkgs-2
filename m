From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lp_solve: broken on aarch64-darwin
Date: Thu, 07 Jul 2022 06:10:03 +0000
Message-ID: <180388.c1177130130@nixpkgs.nixlore.dev>
In-Reply-To: <180388@nixpkgs.nixlore.dev>
References: <180388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180388#issuecomment-1177130130
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, it suffices to use `autoSignDarwinBinariesHook`. I'll open a pull request.
