From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.jdk: 11.0.6-b774 -> 11.0.7-b64
Date: Fri, 10 Jul 2020 09:00:30 +0000
Message-ID: <92837.c656568990@nixpkgs.nixlore.dev>
In-Reply-To: <92837@nixpkgs.nixlore.dev>
References: <92837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/92837#issuecomment-656568990
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy it should be possible to get rid of the warning you mentioned on #82361 by adding `--with-pre-version=` configure flag, like they do [in JBR proper](https://github.com/JetBrains/JetBrainsRuntime/blob/765/jb/project/tools/linux/scripts/mkimages.sh#L87), since that’s what the version check is [looking at](https://github.com/JetBrains/intellij-community/blob/idea/201.7846.76/platform/util/src/com/intellij/util/lang/JavaVersion.java#L199-L200).
