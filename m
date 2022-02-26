From: "thorstenweber83" <thorstenweber83@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-ftp: use resholve.mkDerivation
Date: Sat, 26 Feb 2022 15:04:48 +0000
Message-ID: <157338.r894414123@nixpkgs.nixlore.dev>
In-Reply-To: <157338@nixpkgs.nixlore.dev>
References: <157338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157338#pullrequestreview-894414123
X-GitHub-Login: thorstenweber83
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@abathur 

Finally had some time to take a look!
I think what you are doing with resholve is a good effort to make shell packages more dependable and reproducible.

Ofcourse this makes the package definition a lot more complex to work on and i don't think i have yet understood all the details of how resholve works. So expect some some questions from me when updates to the package are necessary :)

I did some manual testing on NixOS so you can add a check mark to the "x86_64-linux" box.

Reviewed-by: thorstenweber83 <thorstenweber83@users.noreply.github.com>
