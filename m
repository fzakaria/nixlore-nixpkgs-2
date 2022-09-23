From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `rustc.x86_64-darwin` presumably failing on M1 machines
Date: Fri, 23 Sep 2022 01:32:02 +0000
Message-ID: <162137.c1255711867@nixpkgs.nixlore.dev>
In-Reply-To: <162137@nixpkgs.nixlore.dev>
References: <162137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162137#issuecomment-1255711867
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Can we configure ofborg to do emulated builds like hydra? We'll probably just keep tripping over stuff like this otherwise.

> Ofborg already does support emulated x86 builds on our M1s. However, we only have 2 M1s, and 3 x86 machines. Luck of the draw if you get a native or emulated machine.

Sorry, I phrased this badly. I was trying to suggest that ofborg only does emulated builds for consistency with hydra.
