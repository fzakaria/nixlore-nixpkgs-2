From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package: ilua, nice interactive Lua (as a Jupyter kernel)
Date: Fri, 11 Feb 2022 14:04:11 +0000
Message-ID: <148008.c1036245808@nixpkgs.nixlore.dev>
In-Reply-To: <148008@nixpkgs.nixlore.dev>
References: <148008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148008#issuecomment-1036245808
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @bew, the issue is that there was no lua kernel installed to test it (it sounds weird, but I wasn't able to get the one from ilua working). I had to test it outside of NixOS because I wasn't able to find another built kernel on nixpkgs, so I got a kernel, checked that `jupyter kernelspec list` showed it on the list and then ran `ilua -i installed_kernel`, and it worked.
