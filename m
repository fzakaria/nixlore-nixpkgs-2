From: "dguibert" <dguibert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] fix replaceStdenv evaluation: avoid infinite recursion
Date: Fri, 30 Dec 2022 14:19:05 +0000
Message-ID: <144747.c1367943772@nixpkgs.nixlore.dev>
In-Reply-To: <144747@nixpkgs.nixlore.dev>
References: <144747@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1367943772
X-GitHub-Login: dguibert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> TBH I think this is good, but I am unable to build anything right now. I guess the author did build some stuff, could you elaborate your testing @dguibert ?

Hi, as a small testing overview you could read to https://github.com/NixOS/nixpkgs/pull/144747#issuecomment-1172880741
Otherwise I use this on any machines where I have to override glibc (for adding NSS e.g.)
