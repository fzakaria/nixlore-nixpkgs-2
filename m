From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox vaapi (mesa, amdgpu and intel)
Date: Tue, 15 Nov 2022 08:45:55 +0000
Message-ID: <201074.c1314978232@nixpkgs.nixlore.dev>
In-Reply-To: <201074@nixpkgs.nixlore.dev>
References: <201074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201074#issuecomment-1314978232
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting this issue when mixing OS and firefox from very different nixpkgs commits, e.g. OS from recent master and firefox from 22.05.  I suggest you re-check that on your side.

I suspect it's due to the impure library loads.  I think the exact firefox binary from 22.05 that's failing vaapi now did work for me when I used it on 22.05 NixOS.  (Such consequences of impurities are hard to fight.)
