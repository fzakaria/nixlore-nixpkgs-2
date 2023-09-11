From: "kgreunke" <kgreunke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Storage issues on XPS 15 9560 due to kernel regression; failing cryptsetup
Date: Mon, 11 Sep 2023 18:27:31 +0000
Message-ID: <253418.c1714379419@nixpkgs.nixlore.dev>
In-Reply-To: <253418@nixpkgs.nixlore.dev>
References: <253418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253418#issuecomment-1714379419
X-GitHub-Login: kgreunke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I hit this bug this weekend as well.  I ran through a bunch of NixOS minimal isos and narrowed it down to the 6.1.46 kernel.  .44 and .45 work, .46 through .51 do not.  I didn't check any of the other kernel series because I couldn't figure out how to make that work from the isos.  

It's also not just NixOS.  The install on the machine I was testing on is running Manjaro and has the same problem.
