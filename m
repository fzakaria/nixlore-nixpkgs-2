From: "stnert" <stnert@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: deltachat-desktop: build fails
Date: Tue, 25 Oct 2022 00:08:26 +0000
Message-ID: <195741.c1289800714@nixpkgs.nixlore.dev>
In-Reply-To: <195741@nixpkgs.nixlore.dev>
References: <195741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/195741#issuecomment-1289800714
X-GitHub-Login: stnert
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I thought the problem was with libdeltachat, but it's definitely not with libdeltachat, but with deltachat-desktop. 

I know this because I commented out the deltachat-desktop package and left libdeltachat uncommented and gave rebuild switch normally.
