From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] powerdns: fix 32-bit builds against glibc
Date: Thu, 31 Mar 2022 06:40:34 +0000
Message-ID: <166534.c1084156961@nixpkgs.nixlore.dev>
In-Reply-To: <166534@nixpkgs.nixlore.dev>
References: <166534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166534#issuecomment-1084156961
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is for `staging-next` because (surprisingly) the support for 64-bit time_t on 32-bit platforms was only added in glibc 2.34 which still isn't in nixpkgs master.
