From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Initial implementation of cross-compilation to Knuth's MMIX
Date: Fri, 13 Nov 2020 18:43:52 +0000
Message-ID: <102766.c726961095@nixpkgs.nixlore.dev>
In-Reply-To: <102766@nixpkgs.nixlore.dev>
References: <102766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102766#issuecomment-726961095
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kisik21 

> Please clarify: can this architecture run the Linux kernel or is it just bare-metal for now?

The simulator supports some basic system calls. So it's like having a basic OS that just read writes out to serial ports or something.
