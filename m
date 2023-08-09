From: "Kiskae" <Kiskae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia-settings terminated by signal SIGSEGV
Date: Wed, 09 Aug 2023 14:19:43 +0000
Message-ID: <171361.c1671430806@nixpkgs.nixlore.dev>
In-Reply-To: <171361@nixpkgs.nixlore.dev>
References: <171361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/171361#issuecomment-1671430806
X-GitHub-Login: Kiskae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@doronbehar That trace appears to be working as intended, its using the patched glvnd loader.

Could it be that your issue is actually https://github.com/NixOS/nixpkgs/issues/248119?
