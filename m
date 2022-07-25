From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] curl: fix build on certain platforms
Date: Mon, 25 Jul 2022 09:44:36 +0000
Message-ID: <180478.c1193823610@nixpkgs.nixlore.dev>
In-Reply-To: <180478@nixpkgs.nixlore.dev>
References: <180478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180478#issuecomment-1193823610
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dropped attempts on 22.05 backport.  The curl patches don't apply to upstream source of the version we have there (7.83.1).  If someone cares about it, feel free to adjust the patches and file a PR against `staging-22.05`.
