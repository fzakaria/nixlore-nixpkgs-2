From: "niknetniko" <niknetniko@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gramps: 5.1.4 -> 5.1.5
Date: Thu, 28 Apr 2022 10:27:43 +0000
Message-ID: <167234.c1112041789@nixpkgs.nixlore.dev>
In-Reply-To: <167234@nixpkgs.nixlore.dev>
References: <167234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167234#issuecomment-1112041789
X-GitHub-Login: niknetniko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I patch my nixpkgs to use this PR, gramps builds fine, however it cannot run, as it fails:

```console
$ gramps
ResourcePath.ERROR: Unable to determine resource path
```

The same thing happens when using `nixpkgs-review`.
