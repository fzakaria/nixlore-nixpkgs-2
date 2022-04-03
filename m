From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenCL programs segfault when used in combination with AMD GPUs
Date: Sun, 03 Apr 2022 14:43:19 +0000
Message-ID: <166315.c1086883589@nixpkgs.nixlore.dev>
In-Reply-To: <166315@nixpkgs.nixlore.dev>
References: <166315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166315#issuecomment-1086883589
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ...easy way to get older version of ROCm

You can set up an overlay to change the version and hash of the packages.

That said, I'm not sure if there is much that can be done on the NixOS side of things if your hardware is simply not supported. Unless you can find evidence that it should actually work I'm afraid you'll have to dive into debugging ROCm itself here.
