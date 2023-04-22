From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boost182: init at 1.82.0
Date: Sat, 22 Apr 2023 08:16:14 +0000
Message-ID: <227057.c1518557369@nixpkgs.nixlore.dev>
In-Reply-To: <227057@nixpkgs.nixlore.dev>
References: <227057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227057#issuecomment-1518557369
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It's due to https://github.com/boostorg/build/commit/2bce4ad599468790abeed547cd0b7bc52ca69993, we need to patchShebangs then.
