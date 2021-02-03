From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Wed, 03 Feb 2021 07:58:22 +0000
Message-ID: <105439.c772312770@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-772312770
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is this related?
> 
> ```
> hash mismatch in fixed-output derivation '/nix/store/cljnyq0cby3m6mi0lccjh508ap7429xx-tensorflow-2.4.0-deps.tar.gz':
>   wanted: sha256:0615mj7jg04zc8i2095wr0icllzq1i5q0kvigjc7jkzghlrkibby
>   got:    sha256:0s8q5rxq8abr50c5jpwv96ncfc0k8jw7w70ri8viqy031g9v9v45
> ```

Let me have a look...

Oh, yes of course. tensorflow 2 was moved / renamed to tensorflow.
