From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Bump linux_rt Kernels to 5.15.73-rt53 and 6.0.5-rt14 for default and latest, respectively.
Date: Sun, 19 Mar 2023 23:11:38 +0000
Message-ID: <198695.c1475429493@nixpkgs.nixlore.dev>
In-Reply-To: <198695@nixpkgs.nixlore.dev>
References: <198695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198695#issuecomment-1475429493
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd prefer to keep rt kernels on the longterm branches (see the table at https://www.kernel.org/) because this involves less maintenance (no need to clean up obsolete kernels for a long while), and because the rt patches used to require stabilization of their own (at least I had this impression) and could mature more when longterm. So now is definitely the time to add linux_rt_6_1 and set linux_rt_latest to that version. Then after using it for some time, if all goes well, I'd suggest setting linux_rt_default to 6.1 because it is already linux_default.
