From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] kicad.libraries.packages3d: reduce size to allow caching
Date: Sun, 20 Aug 2023 08:40:19 +0000
Message-ID: <248517.c1685226133@nixpkgs.nixlore.dev>
In-Reply-To: <248517@nixpkgs.nixlore.dev>
References: <248517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248517#issuecomment-1685226133
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking forward to having this cached, thanks!

> [kicad: remove kiwi maintainer](https://github.com/NixOS/nixpkgs/pull/248517/commits/da346d9a004243d9969d76bb9564eedab552ce3e)

Can you comment why in the commit message?

Is stepreduce really needed / fully safe? If I read it right, it only takes the final output from 1.9 to 1.6 GiB. IMHO, that's not so big difference compared to the size reduction due to compression. The [code](https://gitlab.com/sethhillbrand/stepreduce/-/blob/master/stepreduce.cpp?ref_type=heads) seems simple enough, but (1) it has no release and (2) it's only packaged in archlinux (AUR) so far: https://repology.org/project/stepreduce/versions. (This is not me rejecting but just telling my current opinion and asking for feedback.)
