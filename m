From: "montchr" <montchr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ast-grep: 11.1 -> 12.2
Date: Tue, 26 Sep 2023 15:19:34 +0000
Message-ID: <257385.c1735764461@nixpkgs.nixlore.dev>
In-Reply-To: <257385@nixpkgs.nixlore.dev>
References: <257385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257385#issuecomment-1735764461
X-GitHub-Login: montchr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cafkafk Thanks for looking into this and opening the issue upstream. Let's see how that pans out.

With regard to commit style, I would recommend keeping the commits separate, which will help trace history in the future. The [contributing guide recommends](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#commit-conventions) "a commit for each logical unit"; I would consider the version/hash updates to be a distinct logical unit from fixes/workarounds for upstream oddities which were newly introduced here because of the update.
