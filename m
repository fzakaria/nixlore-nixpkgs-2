From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] clib: 1.11.4 -> 2.8.1
Date: Sun, 10 Apr 2022 11:43:38 +0000
Message-ID: <167668.r937254002@nixpkgs.nixlore.dev>
In-Reply-To: <167668@nixpkgs.nixlore.dev>
References: <167668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167668#pullrequestreview-937254002
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On startup it is showing this warning:

```
info : You are using clib 2.8.0, a new version is avalable. You can upgrade with the following command: clib upgrade --tag 2.7.0
```

However, it seems upstream forgot to update the version: https://github.com/clibs/clib/blob/2.8.1/src/version.h#L9

So everything looks fine. Did a quick test and seems to work.
