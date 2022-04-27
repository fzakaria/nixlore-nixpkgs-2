From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cue: 0.4.2 -> 0.4.3
Date: Wed, 27 Apr 2022 13:57:20 +0000
Message-ID: <169590.r954955040@nixpkgs.nixlore.dev>
In-Reply-To: <169590@nixpkgs.nixlore.dev>
References: <169590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169590#pullrequestreview-954955040
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Change is good but adding yourself to the maintainer list needs to be a separate commit `maintainers: add bradbeck`

Also if you're in the list It'd be great if you could add yourself as a maintainer for cue, especially since there's no one on there anymore!
If you want help add `jk` there too

```
  meta = with lib; {
    description = "A data constraint language which aims to simplify tasks involving defining and using data";
    homepage = "https://cuelang.org/";
    maintainers = with maintainers; [ bradbeck jk ];
    license = licenses.asl20;
  };
  ```
