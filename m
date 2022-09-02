From: "milahu" <milahu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: FetchFromGitHub doesn't support branch names when using fetchgit
Date: Fri, 02 Sep 2022 16:53:00 +0000
Message-ID: <181935.c1235718169@nixpkgs.nixlore.dev>
In-Reply-To: <181935@nixpkgs.nixlore.dev>
References: <181935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/181935#issuecomment-1235718169
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>> rev = "dev.boringcrypto.go1.18";
>
> fatal: couldn't find remote ref refs/tags/dev.boringcrypto.go1.18

says it all. `rev` should be a tag-name or commit-hash
