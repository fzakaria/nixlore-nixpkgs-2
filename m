From: "lovesegfault" <lovesegfault@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pkgs/stdenv/linux: bootstrap-files for third (and final) mips ABI: n32
Date: Sun, 26 Feb 2023 18:09:39 +0000
Message-ID: <188334.c1445423305@nixpkgs.nixlore.dev>
In-Reply-To: <188334@nixpkgs.nixlore.dev>
References: <188334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188334#issuecomment-1445423305
X-GitHub-Login: lovesegfault
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, looking at the tarballs we currently have there are none with another level of subdir like that, so I'm going to upload this into `mips64el-n32`.

I agree with you that it's confusing, but IMO the entire naming scheme for these is bad, and we should probably just be using the target triple.
