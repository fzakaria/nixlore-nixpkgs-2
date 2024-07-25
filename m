From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vala: work around clang 16 function pointer errors
Date: Thu, 25 Jul 2024 21:35:18 +0000
Message-ID: <252484.c2251436692@nixpkgs.nixlore.dev>
In-Reply-To: <252484@nixpkgs.nixlore.dev>
References: <252484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252484#issuecomment-2251436692
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like upstream added its own meassure to silence those warnings. I think these hook could be removed now.

Could you help with testing @reckenrode?

https://github.com/NixOS/nixpkgs/pull/330015
