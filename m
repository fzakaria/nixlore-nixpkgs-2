From: "euank" <euank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 94: libvirt-6.3.0: 1 advisory [6.7]
Date: Fri, 15 Jan 2021 19:25:12 +0000
Message-ID: <100308.c761141509@nixpkgs.nixlore.dev>
In-Reply-To: <100308@nixpkgs.nixlore.dev>
References: <100308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100308#issuecomment-761141509
X-GitHub-Login: euank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed on master via #109332.
I've found one bug in the update (#109415) that would mean it shouldn't be backported to 20.09 yet, and given the large packaging difference it might be worth waiting for it to be on the unstable channel for a short while before considering backporting.
