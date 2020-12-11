From: "bbigras" <bbigras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Samba fails to start with error: failed to setup guest info
Date: Fri, 11 Dec 2020 16:26:39 +0000
Message-ID: <95796.c743291692@nixpkgs.nixlore.dev>
In-Reply-To: <95796@nixpkgs.nixlore.dev>
References: <95796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95796#issuecomment-743291692
X-GitHub-Login: bbigras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this today. I had to use `nogroup` instead of `nobody` with the `net groupmap add` command.
