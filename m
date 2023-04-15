From: "vgvassilev" <vgvassilev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] cling: update to 0.9
Date: Sat, 15 Apr 2023 10:11:06 +0000
Message-ID: <202114.c1509715244@nixpkgs.nixlore.dev>
In-Reply-To: <202114@nixpkgs.nixlore.dev>
References: <202114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202114#issuecomment-1509715244
X-GitHub-Login: vgvassilev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This means that we have linked LLVMSupport.a twice somehow. Perhaps setting a breakpoint at the static initialization there should hint us who brings the second copy of this library.
