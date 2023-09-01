From: "alois31" <alois31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS boots to tty1 instead of graphical session
Date: Fri, 01 Sep 2023 17:00:05 +0000
Message-ID: <251974.c1703064767@nixpkgs.nixlore.dev>
In-Reply-To: <251974@nixpkgs.nixlore.dev>
References: <251974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/251974#issuecomment-1703064767
X-GitHub-Login: alois31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you check whether SDDM actually runs on tty2? Normally it should start on tty7 (upstream default is tty1, and I have a hack to support this on my system, but nixpkgs patches it to tty7).
