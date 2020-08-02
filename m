From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Some Mesa drivers break with patchelf 0.11
Date: Sun, 02 Aug 2020 06:58:25 +0000
Message-ID: <91145.c667637361@nixpkgs.nixlore.dev>
In-Reply-To: <91145@nixpkgs.nixlore.dev>
References: <91145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91145#issuecomment-667637361
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Agreed, seems like the same stack trace I was dealing with originally. So we were probably just lucky that the layout of the .so didn't trigger the bug with previous versions of patchelf. I expect `master` patchelf should solve that.
