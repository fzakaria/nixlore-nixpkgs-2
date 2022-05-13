From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] spidermonkey_91: 91.8.0 -> 91.9.0
Date: Fri, 13 May 2022 16:11:16 +0000
Message-ID: <172351.c1126222950@nixpkgs.nixlore.dev>
In-Reply-To: <172351@nixpkgs.nixlore.dev>
References: <172351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172351#issuecomment-1126222950
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most important things still depend on spidermonkey 78, sadly. See #157874.

Edit: or maybe it's just libproxy? polkit as well? idk. both have duktape support, but haven't made new releases iirc.
