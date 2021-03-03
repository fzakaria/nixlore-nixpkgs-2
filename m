From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnustep.base fails with undeclared identifier
Date: Wed, 03 Mar 2021 18:54:50 +0000
Message-ID: <114982.c789975037@nixpkgs.nixlore.dev>
In-Reply-To: <114982@nixpkgs.nixlore.dev>
References: <114982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114982#issuecomment-789975037
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After bisecting, this commit https://github.com/NixOS/nixpkgs/commit/c0b3169d4a48bcd8da29157e1cc2c412873e51d6 seems to introduce the failure.
It's Icu's update from 67.1 to 68.2
