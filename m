From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tesseract: fix missing utilities
Date: Fri, 04 Aug 2023 17:26:24 +0000
Message-ID: <219680.r1563294406@nixpkgs.nixlore.dev>
In-Reply-To: <219680@nixpkgs.nixlore.dev>
References: <219680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219680#pullrequestreview-1563294406
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

text2image fails with:
```
./result/bin/text2image: error while loading shared libraries: libpango_training.so: cannot open shared object file: No such file or directory
```

Also probably rebase. Sorry for the late review.
