From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] tensorflow: update to 2.3.0
Date: Fri, 11 Sep 2020 04:41:02 +0000
Message-ID: <95824.c690869534@nixpkgs.nixlore.dev>
In-Reply-To: <95824@nixpkgs.nixlore.dev>
References: <95824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95824#issuecomment-690869534
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Updated with proper commit message formatting, and squashed.

@jyp Perhaps we should stay on cudatoolkit-10? I think that will resolve your issue; minimum nvidia driver is 450.51.06. This was added in 9edafbc1b72.
