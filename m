From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: ati drivers are no longer supported by any kernel >=4.1
Date: Wed, 26 May 2021 20:45:39 +0000
Message-ID: <123972.c849105519@nixpkgs.nixlore.dev>
In-Reply-To: <123972@nixpkgs.nixlore.dev>
References: <123972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123972#issuecomment-849105519
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had a line like:
```
boot.kernelPackages = pkgs.linuxPackages_latest;
```

Defined twice in two files (my configuration is splitted in different imports) and was getting the same error.
If I pull either one off, then it builds fine.

(this worked fine before)
