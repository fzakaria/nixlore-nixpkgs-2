From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bootstrap-tools: disable iconv for the `hello` test
Date: Mon, 21 Mar 2022 09:40:39 +0000
Message-ID: <158517.c1073686584@nixpkgs.nixlore.dev>
In-Reply-To: <158517@nixpkgs.nixlore.dev>
References: <158517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158517#issuecomment-1073686584
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the hydra.nixos.org point of view, aarch64-darwin seems maybe even better supported than x86_64-darwin, and in future it's unlikely to shift the other way anymore.  One issue is that it's apparently difficult to get reasonable Apple x86 HW (in terms of cost- and power- efficiency).  Even to the point of using M1 emulation for x86, though some builds do have issues with that.

I'm avoiding darwin stuff; `@grahamc` would be the one to ask further.
