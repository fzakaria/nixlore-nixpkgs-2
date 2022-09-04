From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gst-plugins-bad cannot use nvcodec by default
Date: Sun, 04 Sep 2022 17:10:09 +0000
Message-ID: <189217.c1236381405@nixpkgs.nixlore.dev>
In-Reply-To: <189217@nixpkgs.nixlore.dev>
References: <189217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189217#issuecomment-1236381405
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This leads me to believe that it might be fixable by changing the rpath of libgstnvcodec.

If you mean RUNPATH by rpath, then the answer is no. I `addOpenGLRunpath` lingstnvcodec.so when I `addOpenGLRunpath` all libs of gst-plugins-bad.

The changes of RUNPATH in the log do look weird.
