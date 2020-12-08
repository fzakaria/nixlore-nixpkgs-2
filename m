From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: borgbackup: fails to build
Date: Tue, 08 Dec 2020 15:11:29 +0000
Message-ID: <106266.c740678092@nixpkgs.nixlore.dev>
In-Reply-To: <106266@nixpkgs.nixlore.dev>
References: <106266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/106266#issuecomment-740678092
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was actually `llfuse`, a dependency of `borgbackup` being broken, which got fixed (https://github.com/NixOS/nixpkgs/issues/106290). I was able to successfully built borgbackup and the corresponding VM test on master.
