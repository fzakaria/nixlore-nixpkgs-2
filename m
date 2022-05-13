From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] http-parser: fix i686 build
Date: Fri, 13 May 2022 14:37:33 +0000
Message-ID: <172866.c1126130009@nixpkgs.nixlore.dev>
In-Reply-To: <172866@nixpkgs.nixlore.dev>
References: <172866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172866#issuecomment-1126130009
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure what the right solution is here. It seems like that patch is already rotting a little over time: https://github.com/nodejs/http-parser/issues/526.

There is a case to be made that, given the general lack of upstream development, the "cleanest" path is to just only enable it when it's needed, since there's no clear upstream resolution for how to address the patch's own edge cases and failures on other architectures.
