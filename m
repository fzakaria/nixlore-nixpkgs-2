From: "PhilippWoelfel" <PhilippWoelfel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fail2ban cannot send mail
Date: Mon, 24 Jan 2022 19:35:16 +0000
Message-ID: <156480.c1020469573@nixpkgs.nixlore.dev>
In-Reply-To: <156480@nixpkgs.nixlore.dev>
References: <156480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156480#issuecomment-1020469573
X-GitHub-Login: PhilippWoelfel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For sendmail there is also the problem with the sendmail binary not being found. I think I got that to work at some point by changing the fail2ban derivation so that it uses a different path replacement for the sendmail binary, but then I ran into the  SUID/SGID problem.
