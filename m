From: "schuelermine" <schuelermine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nano: add file as a dependency to allow libmagic usage
Date: Wed, 13 Sep 2023 09:21:45 +0000
Message-ID: <251767.c1717264955@nixpkgs.nixlore.dev>
In-Reply-To: <251767@nixpkgs.nixlore.dev>
References: <251767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251767#issuecomment-1717264955
X-GitHub-Login: schuelermine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why is libmagic dangerous? Also, nano itself is written in C.
I don’t see by what standard we can judge this to be “bloat” considering _it’s in the documentation for nano, so it’s officially a feature_. After all, nano is not a minimal editor, just a small one.
Also, there is a tiny version of nano enabled with the `enableTiny` flag if what you want is a _minimal_ editor.
Granted, `file` is _much_ bigger than `nano`. So maybe there could be an option to enable/disable `file` specifically? I don’t see why it shouldn’t be on by default though.
