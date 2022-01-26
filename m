From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Expose kernel version in toplevel
Date: Wed, 26 Jan 2022 10:51:13 +0000
Message-ID: <114351.c1022083490@nixpkgs.nixlore.dev>
In-Reply-To: <114351@nixpkgs.nixlore.dev>
References: <114351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114351#issuecomment-1022083490
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 


> Sorry for only just looking at this, what's the advantage of this over looking at the version in the linux kernel store path, i.e.
> 
> ```python
>     kernel_dir = os.path.dirname(os.path.realpath("%s/kernel" % generation_dir))
>     kernel_version = re.match(".*?-([0-9].*)", kernel_dir).group(1)
> ```
> 
> (plus error checking)?

right that should work, and is a lot simpler!
