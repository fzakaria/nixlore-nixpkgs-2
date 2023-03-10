From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i3status-rust: 0.22.0 -> 0.30.4
Date: Fri, 10 Mar 2023 11:38:24 +0000
Message-ID: <217546.c1463679841@nixpkgs.nixlore.dev>
In-Reply-To: <217546@nixpkgs.nixlore.dev>
References: <217546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/217546#issuecomment-1463679841
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not certain if there is an "official" policy for cases like this. No other packages depend on `i3status-rust`, the old version is no longer supported by upstream and users can always pin an older version of `nixpkgs` if they really need the outdated version of `i3status-rust`. Therefore, in my humble opinion, it wouldn't hurt to have only the latest version.
