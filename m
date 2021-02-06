From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] html2text: 1.3.2a -> 2.0.0
Date: Sat, 06 Feb 2021 07:41:37 +0000
Message-ID: <112094.r584836389@nixpkgs.nixlore.dev>
In-Reply-To: <112094@nixpkgs.nixlore.dev>
References: <112094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112094#pullrequestreview-584836389
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112094#issuecomment-774417586)
- [ ] all depending packages build
- [x] library tested on x86_64

```bash
...ew/pr-112094]$ ./results/html2text/bin/html2text -version
This is html2text, version 2.0.0
[...]
...ew/pr-112094]$ ./results/html2text/bin/html2text convert.html 
****** My First Heading ******
My first paragraph.
...ew/pr-112094]$ ./results/html2text/bin/html2text test.html 
Segmentation fault (core dumped)
```

Looks good to me.

The segmentation fault is caused by the limitations of the tool. Like if you try to convert an actual website instead of content from an e-mail client.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
