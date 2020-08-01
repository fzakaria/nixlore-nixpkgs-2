From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/sshd: change authorizedKeysFiles
Date: Sat, 01 Aug 2020 18:06:33 +0000
Message-ID: <94434.c667567744@nixpkgs.nixlore.dev>
In-Reply-To: <94434@nixpkgs.nixlore.dev>
References: <94434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94434#issuecomment-667567744
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea behind the current code is to merge by default and have the user specify `mkForce` if they want to override. I think the current behavior is ideal.
