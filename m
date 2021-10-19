From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uboot: increase rpi kernel size patch
Date: Tue, 19 Oct 2021 23:37:40 +0000
Message-ID: <139825.c947185799@nixpkgs.nixlore.dev>
In-Reply-To: <139825@nixpkgs.nixlore.dev>
References: <139825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139825#issuecomment-947185799
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm still getting this issue on latest unstable with my rpi 3 model b. But with one difference, only later generations are effected, and all older ones still boot fine. 

Shown here is it trying to boot into the newer generations, failing and then finally succeeding on an older one:
![](https://media.discordapp.net/attachments/570351749848891393/899143520324050964/PXL_20211017_035427482.MP.jpg?width=921&height=691)

I hadn't updated it in ages, but it seems like anything made in September works fine.

As a workaround I'm using the 5.4 kernel, which boots fine
