From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rizin: 0.4.0 -> 0.4.1
Date: Sat, 17 Sep 2022 20:16:19 +0000
Message-ID: <191582.c1250134437@nixpkgs.nixlore.dev>
In-Reply-To: <191582@nixpkgs.nixlore.dev>
References: <191582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191582#issuecomment-1250134437
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it is a Meson misfeature (as mentioned in https://github.com/mesonbuild/meson/pull/9904) and we should not introduce hacks to accommodate it. Instead we should patch `rizin` to use `find_program` as using the Meson’s `python` module for finding the interpreter is bad anyway: https://github.com/hughsie/libxmlb/pull/116#issue-1118399756
