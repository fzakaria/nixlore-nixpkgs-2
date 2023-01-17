From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qq: inupt-method not work
Date: Tue, 17 Jan 2023 06:37:46 +0000
Message-ID: <210865.c1384901796@nixpkgs.nixlore.dev>
In-Reply-To: <210865@nixpkgs.nixlore.dev>
References: <210865@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/210865#issuecomment-1384901796
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://nixos.org/manual/nixos/stable/index.html#module-services-input-methods-troubleshooting
This problem cause of this is that IBus is depending on a different version of glib to what the applications are depending on. 
https://github.com/NixOS/nixpkgs/pull/211190
Now this problem should be solved.
