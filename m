From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: clang python bindings
Date: Wed, 01 Sep 2021 10:55:40 +0000
Message-ID: <89214.c910168206@nixpkgs.nixlore.dev>
In-Reply-To: <89214@nixpkgs.nixlore.dev>
References: <89214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89214#issuecomment-910168206
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I made a packaging attempt here: https://github.com/bjornfor/nixpkgs/commit/63d7b5a236889f223fbfc4b96b2a63b212dba1ae. The major thing that's missing is how to make the python module (or libclang) find system headers. It'd be nice to have some sort of wrapper, but how to wrap a python _module_? (As a workaround one can wrap the python interpreter.)
