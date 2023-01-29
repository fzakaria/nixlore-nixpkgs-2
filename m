From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mail (GNU Mailutils) can't send messages from systemd service via Postfix as local MTA
Date: Sun, 29 Jan 2023 17:00:25 +0000
Message-ID: <90248.c1407716040@nixpkgs.nixlore.dev>
In-Reply-To: <90248@nixpkgs.nixlore.dev>
References: <90248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90248#issuecomment-1407716040
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have you tried `readWritePaths` settings? I had the same problem.
in my case it was: `ReadWritePaths = ["/var/lib/postfix/queue/maildrop/"];`
