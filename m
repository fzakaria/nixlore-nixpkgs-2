From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add currently compiling package dirs to load-path
Date: Wed, 06 Jan 2021 21:08:52 +0000
Message-ID: <107777.c755699683@nixpkgs.nixlore.dev>
In-Reply-To: <107777@nixpkgs.nixlore.dev>
References: <107777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107777#issuecomment-755699683
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you also try removing the ```--eval=\"(add-to-list 'comp-eln-load-path \\\"$out/share/emacs/native-lisp/\\\")\"``` stanza from the native compile command and compare the output?
