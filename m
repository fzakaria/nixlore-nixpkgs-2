From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wrapQtAppsHook broken on macOS
Date: Thu, 18 Mar 2021 07:58:56 +0000
Message-ID: <102044.c801713772@nixpkgs.nixlore.dev>
In-Reply-To: <102044@nixpkgs.nixlore.dev>
References: <102044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102044#issuecomment-801713772
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would patchelf availability even fix anything in that check? Darwin binaries aren't ELF files, they're Mach-Os.

![grafik](https://user-images.githubusercontent.com/23431373/111591420-b764a480-87c7-11eb-8adf-67c65493c5dd.png)
