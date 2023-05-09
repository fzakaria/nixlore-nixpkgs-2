From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: perlPackages.TextWrapI18N on *-darwin
Date: Tue, 09 May 2023 12:22:20 +0000
Message-ID: <230776.c1540025777@nixpkgs.nixlore.dev>
In-Reply-To: <230776@nixpkgs.nixlore.dev>
References: <230776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230776#issuecomment-1540025777
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Darwin has `locale` in `darwin.adv_cmds`. It would be better to use that instead of the impure one from the system, which might have sandbox issues. (I tried commenting on the PR, but GitHub won’t let me.)
