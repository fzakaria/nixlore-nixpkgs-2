From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jabref: 3.8.1 -> 5.1
Date: Fri, 05 Feb 2021 03:51:32 +0000
Message-ID: <101287.c773768741@nixpkgs.nixlore.dev>
In-Reply-To: <101287@nixpkgs.nixlore.dev>
References: <101287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101287#issuecomment-773768741
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@wamserma Hi, thanks for the awesome contribution of bringing JabRef up to 5.1! I just thought I'd mention that I've found that if I use this then opening external files (e.g. attaching a PDF to an entry an opening it, or opening any clickable URL in JabRef) does not work (I'm on NixOS 20.09). With errors such as `java.io.IOException: Cannot run program "xdg-open": error=2, No such file or directory`. I have found a workaround which is to use @tyrion's approach (using the .deb) mentioned here https://github.com/NixOS/nixpkgs/issues/86331#issuecomment-636693631 - changing it to 5.1 (and the hash of course) works fine. I'm not sure how easy/hard fixing that issue with 5.1 in nixpkgs would be but just thought I'd mention it. I'm happily using @tyrion's approach for now :slightly_smiling_face:
