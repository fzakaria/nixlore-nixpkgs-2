From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] abi-dumper: fix cross compilation
Date: Sat, 24 Sep 2022 10:48:58 +0000
Message-ID: <192708.r1119243664@nixpkgs.nixlore.dev>
In-Reply-To: <192708@nixpkgs.nixlore.dev>
References: <192708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192708#pullrequestreview-1119243664
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

I confirm this ~~fixes~~ builds in cross compilation.

But. I'm not sure this change is without side effects:

![image](https://user-images.githubusercontent.com/5861043/192094126-5abf79bf-a232-4f89-b38b-4c0be9dd9088.png)

So I'm reverting this.

Reviewed-by: superherointj <superherointj@users.noreply.github.com>
