From: "peterbecich" <peterbecich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: spago
Date: Sat, 09 Sep 2023 06:40:05 +0000
Message-ID: <251496.c1712433686@nixpkgs.nixlore.dev>
In-Reply-To: <251496@nixpkgs.nixlore.dev>
References: <251496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251496#issuecomment-1712433686
X-GitHub-Login: peterbecich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found this issue. I am investigating here: https://github.com/NixOS/nixpkgs/issues/253198

I have merged some changes to `spago` to improve compatibility.

However, some other dependencies are broken on `nixpkgs` such as `aeson_2_2_0_0`: https://github.com/NixOS/nixpkgs/issues/254183
