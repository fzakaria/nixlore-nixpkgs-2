From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openssl_3_1: init at 3.1.3
Date: Fri, 04 Aug 2023 16:33:31 +0000
Message-ID: <244893.c1665890689@nixpkgs.nixlore.dev>
In-Reply-To: <244893@nixpkgs.nixlore.dev>
References: <244893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244893#issuecomment-1665890689
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was also discussed on PR #221206

For me the main point is that 3.x [are supposed to be](https://www.openssl.org/policies/releasestrat.html) "API/ABI compatible feature releases".  In that case I'm for switching default to 3.1 on nixpkgs unstable/master.  We could keep a non-default 3.0 as well, that's rather cheap and perhaps someone will find it useful.
