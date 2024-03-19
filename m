From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcamera: does not build reproducibly
Date: Tue, 19 Mar 2024 12:55:54 +0000
Message-ID: <230289.c2007106113@nixpkgs.nixlore.dev>
In-Reply-To: <230289@nixpkgs.nixlore.dev>
References: <230289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230289#issuecomment-2007106113
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Feedback from Laurent was, (I think he mentioned this on one of the patches too) - but an externally provided file containing the checksums isn't going to work. We can't make it 'easy' for vendors to circumvent the whole restrction in the first place by telling users "Here, put this binary blob in /usr/lib/xxx.so and add `03cfd743661f07975fa2f1220c5194cbaff48451 /usr/lib/xxx.so` to /usr/lib/libcamera.checksums.file

Right, that was the feedback on the first patch (https://lists.libcamera.org/pipermail/libcamera-devel/2024-January/040224.html) and fixed in the second patch (https://lists.libcamera.org/pipermail/libcamera-devel/2024-January/040244.html) which embeds the checksums in the binary instead of in an externally provided file.
