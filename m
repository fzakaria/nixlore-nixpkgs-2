From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Doas and Sudo broken on nixos.
Date: Thu, 18 Feb 2021 02:33:16 +0000
Message-ID: <113530.c780999855@nixpkgs.nixlore.dev>
In-Reply-To: <113530@nixpkgs.nixlore.dev>
References: <113530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/113530#issuecomment-780999855
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What command are you running?

What is the output of `echo $PATH`?

EDIT: What happens if you run `PATH=/run/wrappers/bin:$PATH doas echo hi`?
