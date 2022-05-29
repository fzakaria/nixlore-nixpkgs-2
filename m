From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt6.qtwebengine: fix LibraryExecutablesPath
Date: Sun, 29 May 2022 16:05:33 +0000
Message-ID: <175306.c1140478479@nixpkgs.nixlore.dev>
In-Reply-To: <175306@nixpkgs.nixlore.dev>
References: <175306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175306#issuecomment-1140478479
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That's it, but for the other qt modules, binaries in libexec are mainly for development and should be in the $dev output. Can we instead try moving the single binary of qtwebengine to $out and see if that works?  Having a runtime reference of $dev output is strange itself too.
