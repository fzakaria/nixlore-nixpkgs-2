From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Correctly joining `LD_LIBRARY_PATH` and similar bash variables throughout nixpkgs
Date: Thu, 04 Nov 2021 22:42:08 +0000
Message-ID: <144646.c961487435@nixpkgs.nixlore.dev>
In-Reply-To: <144646@nixpkgs.nixlore.dev>
References: <144646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/144646#issuecomment-961487435
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did a treewide pass for this last year at #76804, then fixed a new instance at #89243. It would be nice to have an automatic CI check for this.
