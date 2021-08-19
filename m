From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] virtualbox: 6.1.22 -> 6.1.26
Date: Thu, 19 Aug 2021 18:58:34 +0000
Message-ID: <132223.c902162350@nixpkgs.nixlore.dev>
In-Reply-To: <132223@nixpkgs.nixlore.dev>
References: <132223@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132223#issuecomment-902162350
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm also seeing problems. On the commit of this upgrade, the `VirtualBox` UI shows:

```
Failed to construct device 'ichac97' instance #0 (VERR_INVALID_PARAMETER)
```

... for me. Since ich ac97 is the audio card, I tried disabling audio for this image and that seems to resolve the failure.
