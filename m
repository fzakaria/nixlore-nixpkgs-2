From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages: Clean up outputs
Date: Thu, 29 Apr 2021 19:53:18 +0000
Message-ID: <111487.r647558463@nixpkgs.nixlore.dev>
In-Reply-To: <111487@nixpkgs.nixlore.dev>
References: <111487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111487#pullrequestreview-647558463
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Overall this looks very sane to me, although I haven't reviewed the patches and haven't done any build testing yet (what sort of testing have you done?).

I wonder if we can merge then `-manpages` packages into the main one or at least install the manpages to the `man` output *if* man pages are enabled (I guess having them always enabled complicates the bootstrap because of python).
