From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] acpica-tools: 20200430 -> 20200925 (and remove redundant iasl package)
Date: Wed, 25 Nov 2020 23:10:23 +0000
Message-ID: <101821.c733985257@nixpkgs.nixlore.dev>
In-Reply-To: <101821@nixpkgs.nixlore.dev>
References: <101821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101821#issuecomment-733985257
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As @SuperSandro2000 originally suggested, if you remove the alias you should replace it with a `throw` that directs the user to the new package. If you have neither one it can be hard to fix a broken config.

This has most of the benefit of an alias (since does not cause big problems downstream) without any potential for confusion. Alias or throw are both fine in my book, but you should add one of them.
