From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openssl: 1.1.1k -> 1.1.1l
Date: Sun, 29 Aug 2021 02:03:03 +0000
Message-ID: <135611.c907716279@nixpkgs.nixlore.dev>
In-Reply-To: <135611@nixpkgs.nixlore.dev>
References: <135611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135611#issuecomment-907716279
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Critical security updates take precedence over most everything else, that's why we pause most other jobs on hydra for them.

OpenSSL is at the core of every distro and very often exposed to the internet, which is why it is so crucial to get these updates out to users quickly.
