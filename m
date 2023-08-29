From: "zeuner" <zeuner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Call for help: build failure: tensorflow
Date: Tue, 29 Aug 2023 07:00:06 +0000
Message-ID: <250245.c1696879124@nixpkgs.nixlore.dev>
In-Reply-To: <250245@nixpkgs.nixlore.dev>
References: <250245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250245#issuecomment-1696879124
X-GitHub-Login: zeuner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Great, thanks. Looking at this information, I guess CVE-2023-33976 could be fixed by either upgrading to https://github.com/tensorflow/tensorflow/tree/v2.13.0, or possibly by backporting https://github.com/tensorflow/tensorflow/commit/915884fdf5df34aaedd00fc6ace33a2cfdefa586.
