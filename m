From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zramswap.memoryPercent is incorrect or at least misleading
Date: Sat, 29 Apr 2023 02:19:07 +0000
Message-ID: <103106.c1528498537@nixpkgs.nixlore.dev>
In-Reply-To: <103106@nixpkgs.nixlore.dev>
References: <103106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103106#issuecomment-1528498537
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we should not actually implement the limit as it would lockup the system when the limit is hit (I doubt if zram-generator even exposes this as an option). Instead we should fix the option description to reflect its true meaning, may as well raise the default value to 100% or even 150%, right?
