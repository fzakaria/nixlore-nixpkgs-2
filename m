From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fetchzip: add extension parameter
Date: Tue, 10 Aug 2021 14:46:21 +0000
Message-ID: <133350.c896092258@nixpkgs.nixlore.dev>
In-Reply-To: <133350@nixpkgs.nixlore.dev>
References: <133350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133350#issuecomment-896092258
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suppose there is hack for the name problem as well:
```nix
fetchzip {
  urls = [
    "file.zip"
    "http://example.com/?longfilename"
  ];
}
```
I am not saying that I invite anyone to do this.
