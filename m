From: "campbellcole" <campbellcole@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: godot_4 (4.0-rc.1, 4.0-stable) fails to run due to X server error
Date: Thu, 02 Mar 2023 20:48:52 +0000
Message-ID: <219229.c1452523062@nixpkgs.nixlore.dev>
In-Reply-To: <219229@nixpkgs.nixlore.dev>
References: <219229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219229#issuecomment-1452523062
X-GitHub-Login: campbellcole
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to solve the issue by running a full upgrade on my system. I don't know which packages were broken, but I am now on kernel 6.1.14 and the issue is gone. There must have been a regression in some package somewhere that has since been fixed.
