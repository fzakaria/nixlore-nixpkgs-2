From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 20.09 Feature freeze items
Date: Sun, 11 Oct 2020 02:15:42 +0000
Message-ID: <95475.c706638827@nixpkgs.nixlore.dev>
In-Reply-To: <95475@nixpkgs.nixlore.dev>
References: <95475@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95475#issuecomment-706638827
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

<s>In https://github.com/NixOS/nixpkgs/pull/100195 redis default bind is readjusted from wildcard to localhost, which corrects what to me seems like unexpected (no other distro does this) and insecure behaviour (no auth by default) and I'd be glad if we could get that into 20.09.</s>

Not as critical as I expected it to be, because redis defaults to protected mode when not bound to localhost and accessed without password.
