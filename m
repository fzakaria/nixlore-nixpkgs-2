From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cross: regression with armv7 pkgsStatic (error: C compiler cannot create executables)
Date: Sun, 07 Mar 2021 20:05:01 +0000
Message-ID: <114953.c792343282@nixpkgs.nixlore.dev>
In-Reply-To: <114953@nixpkgs.nixlore.dev>
References: <114953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114953#issuecomment-792343282
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@samueldr I got the condition wrong. This looks like a relevant bug
https://bugs.launchpad.net/ubuntu/+source/gcc-4.4/+bug/503448
Your proposed solution appears reasonable to me.
