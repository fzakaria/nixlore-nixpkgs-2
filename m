From: "dmrauh" <dmrauh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to build simpy
Date: Tue, 16 Jun 2020 10:28:42 +0000
Message-ID: <90494.c644678888@nixpkgs.nixlore.dev>
In-Reply-To: <90494@nixpkgs.nixlore.dev>
References: <90494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90494#issuecomment-644678888
X-GitHub-Login: dmrauh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding `setuptools_scm` to `nativeBuildInputs` and `pytestCheckHook` to `checkInputs` fixes the issue. This is a bit weird, as I'm not sure why the derivation worked before, without these dependencies.
