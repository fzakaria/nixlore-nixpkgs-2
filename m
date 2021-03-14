From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bepasty: Service fails to start
Date: Sun, 14 Mar 2021 16:59:45 +0000
Message-ID: <116326.c798941231@nixpkgs.nixlore.dev>
In-Reply-To: <116326@nixpkgs.nixlore.dev>
References: <116326@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116326#issuecomment-798941231
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pygments before 2.7.4 is vulnerable to an infinite loop on certain user inputs (CVE-2021-20270), so I would not recommend downgrading the dependency.

https://github.com/pygments/pygments/commit/f91804ff4772e3ab41f46e28d370f57898700333
