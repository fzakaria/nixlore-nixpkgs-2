From: "jeffutter" <jeffutter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kafkacat: 1.6.0 -> 1.7.0
Date: Wed, 01 Sep 2021 01:00:30 +0000
Message-ID: <135512.c909772927@nixpkgs.nixlore.dev>
In-Reply-To: <135512@nixpkgs.nixlore.dev>
References: <135512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135512#issuecomment-909772927
X-GitHub-Login: jeffutter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is broken for me as well. The resulting path is empty:
```
> ls -l /nix/store/wyqxss477xwzy94vffnb54177zzwwgsi-kafkacat-1.7.0
<nothing>
```
Even the chick in the ticket shows that the resulting directory is empty:

> directory tree listing: gist.github.com/2096fff72f0e1a50f19ea59a9f7ab87e
