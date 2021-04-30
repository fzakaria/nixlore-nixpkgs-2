From: "colemickens" <colemickens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pcscd's nixos module by default returns policykit auth errors
Date: Fri, 30 Apr 2021 09:00:41 +0000
Message-ID: <121121.c829952258@nixpkgs.nixlore.dev>
In-Reply-To: <121121@nixpkgs.nixlore.dev>
References: <121121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121121#issuecomment-829952258
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect that's because that exact sort of change would've triggered a restart of the gpg-agent unit; gnome3 pinentry should works fine with sway.

Anyway, glad it's working and that y'all confirmed @tadfisher's work-around.
