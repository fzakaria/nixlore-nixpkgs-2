From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/40] staging-next-22.05 - iteration 11 - 2022-09-23
Date: Mon, 26 Sep 2022 08:00:30 +0000
Message-ID: <192564.c1257646490@nixpkgs.nixlore.dev>
In-Reply-To: <192564@nixpkgs.nixlore.dev>
References: <192564@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192564#issuecomment-1257646490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We have basically no `*-darwin` binaries.  We'd have to wait for several more days (at least), and I wouldn't be happy about delaying security fixes for `*-linux` just because of that.
    
So let's "skip" this iteration for darwin.  It has a separate channel, so those users shouldn't be significantly affected by this merge.
