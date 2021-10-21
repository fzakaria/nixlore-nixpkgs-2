From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: postgresqlPackages.age fails to build: error: void value not ignored as it ought to be
Date: Thu, 21 Oct 2021 07:33:49 +0000
Message-ID: <142427.c948337784@nixpkgs.nixlore.dev>
In-Reply-To: <142427@nixpkgs.nixlore.dev>
References: <142427@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142427#issuecomment-948337784
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected regression down to 5870dfba88f173dc1e5487483ba0477dedc0ca45 `postgresql: use postgresql_13 instead of postgresql_11`..

- postgresql11Packages.age: succeeds
- postgresql12Packages.age: fails
- postgresql13Packages.age: fails
