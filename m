From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] asciigraph: 0.5.3 -> 0.5.5
Date: Sat, 28 May 2022 10:10:45 +0000
Message-ID: <174367.c1140227822@nixpkgs.nixlore.dev>
In-Reply-To: <174367@nixpkgs.nixlore.dev>
References: <174367@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174367#issuecomment-1140227822
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change looks okay:

- Ansi colors support for graphs
- Option to plot multiple series together
- Dockerfile file support

Tested with `seq 1 72 | ./bin/asciigraph -h 10 -c "plot data from stdin"`
