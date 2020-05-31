From: "danielfullmer" <danielfullmer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: add missing tools
Date: Sun, 31 May 2020 21:24:18 +0000
Message-ID: <89195.c636532195@nixpkgs.nixlore.dev>
In-Reply-To: <89195@nixpkgs.nixlore.dev>
References: <89195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89195#issuecomment-636532195
X-GitHub-Login: danielfullmer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to reproduce this in a VM with ext4. It turns out this issue was fixed in the most recent version of diffoscope:
https://salsa.debian.org/reproducible-builds/diffoscope/-/issues/74

So, I added a commit bumping to `146`. Built and tested `diffoscope` with and without `enableBloat`.

---

(edit: Whoops, it looks like you beat me to it!)
