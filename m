From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discount: enable parallel builds
Date: Thu, 21 Oct 2021 19:58:51 +0000
Message-ID: <142491.c948957882@nixpkgs.nixlore.dev>
In-Reply-To: <142491@nixpkgs.nixlore.dev>
References: <142491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142491#issuecomment-948957882
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
ld: cannot find -lmarkdown
collect2: error: ld returned 1 exit status
```
Aha, this one was fixed upstream as https://github.com/Orc/discount/commit/e42188e6c4c30d9de668cf98d98dd0c13ecce7cf.patch. Merged it into this patch as well as it changes the same line. Should be better now.

@ofborg build discount
