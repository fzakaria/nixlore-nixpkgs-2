From: "JosephLucas" <JosephLucas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opensmtpd: missing makemap binary
Date: Mon, 09 Aug 2021 16:09:00 +0000
Message-ID: <100419.c895350244@nixpkgs.nixlore.dev>
In-Reply-To: <100419@nixpkgs.nixlore.dev>
References: <100419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100419#issuecomment-895350244
X-GitHub-Login: JosephLucas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By adding `ln -s $out/bin/smtpctl $out/bin/makemap` in the builder, do you mean that `smtpctl` and `makemap` are two cmd names for the same thing ? i.e. with the same user interface. 

What does `exec -a cmd1 cmd2` ?
