From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] signal-desktop: fix usage of gappsWrapperArgs with binary wrapper
Date: Tue, 10 May 2022 09:56:13 +0000
Message-ID: <172315.c1122178814@nixpkgs.nixlore.dev>
In-Reply-To: <172315@nixpkgs.nixlore.dev>
References: <172315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172315#issuecomment-1122178814
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah ok, while this does work, it has the side effect of only creating a single non-binary wrapper (contrary to my intention), so should probably not be merged as is..
