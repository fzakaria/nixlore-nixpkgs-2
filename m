From: "miallo" <miallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jq: 1.6 -> 1.7
Date: Fri, 08 Sep 2023 21:09:02 +0000
Message-ID: <246515.c1712224553@nixpkgs.nixlore.dev>
In-Reply-To: <246515@nixpkgs.nixlore.dev>
References: <246515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246515#issuecomment-1712224553
X-GitHub-Login: miallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The reason why I directly jumped to the conclusion that it had to do with the mentioned jq issue is that that log contained the lines:
```
==57649== Command: /usr/ports/textproc/jq/work/jq-jq-1.7/jq -b -n --jsonargs null invalid
==57649== 
/usr/ports/textproc/jq/work/jq-jq-1.7/jq: invalid JSON text passed to --jsonargs
Use /usr/ports/textproc/jq/work/jq-jq-1.7/jq --help for help with command-line options,
or see the jq manpage, or online docs  at https://jqlang.github.io/jq
```
which was pretty much what I saw in the error message so I felt confirmed. I did not question my beliefs. Sorry for that!

What is the procedure for such a dependency failure? This PR in itself is great, but I don't know how to deal with it breaking other packages...
