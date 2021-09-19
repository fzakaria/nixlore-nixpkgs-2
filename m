From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] phoronix-test-suite: run missing hooks: preInstall, postInstall
Date: Sun, 19 Sep 2021 06:56:11 +0000
Message-ID: <138444.c922425274@nixpkgs.nixlore.dev>
In-Reply-To: <138444@nixpkgs.nixlore.dev>
References: <138444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138444#issuecomment-922425274
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@davidak: I want to wrap it with LD_LIBRARY_PATH (libnss_ldap and libsss) for use on non-NixOS with non-local users. (Otherwise the program fails quite badly trying to create directories in the root file system instead of users HOME.) I hope something like https://github.com/NixOS/nixpkgs/pull/111194 will be merged soon.
