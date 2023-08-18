From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] {lcrq,librecast,lcsync}: init at {0.1.0, 0.7-RC3, 0.2.1}
Date: Fri, 18 Aug 2023 13:32:18 +0000
Message-ID: <248437.c1683927910@nixpkgs.nixlore.dev>
In-Reply-To: <248437@nixpkgs.nixlore.dev>
References: <248437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248437#issuecomment-1683927910
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: https://todo.sr.ht/~librecast/lcrq/8

"Darwin lacks htobe32 & htobe64, among the other functions in that family for bite swapping. 
Try using a [wrapper](https://gist.github.com/panzi/6856583#file-portable_endian-h-L20) which makes use of the functions in [libkern/OSByteOrder.h](https://github.com/apple-oss-distributions/xnu/blob/xnu-8796.141.3/libkern/libkern/OSByteOrder.h)"

Brett Sheffield also put a call out as we have no access to test this architecture.  

https://chaos.social/@dentangle/110909926788632013
