From: "aviallon" <aviallon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ccache doesn't work for linux kernel
Date: Fri, 06 Dec 2024 10:58:42 +0000
Message-ID: <153343.c2522858445@nixpkgs.nixlore.dev>
In-Reply-To: <153343@nixpkgs.nixlore.dev>
References: <153343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153343#issuecomment-2522858445
X-GitHub-Login: aviallon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@alberand This needs to be overriden in the derivation's environment. Your shell's environment is completely ignored.
And no, they are not all reset to zero. `SOURCE_DATE_EPOCH` is computed from the last commit's date.
