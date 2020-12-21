From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sshd: Unable to load host key, empty file
Date: Mon, 21 Dec 2020 13:10:32 +0000
Message-ID: <98842.c748965737@nixpkgs.nixlore.dev>
In-Reply-To: <98842@nixpkgs.nixlore.dev>
References: <98842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98842#issuecomment-748965737
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm. I am using flakes.

NB: I removed the empty keys I had  already in /etc/ssh, restarted the server and now it looks ok.
