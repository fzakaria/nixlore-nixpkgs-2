From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dmd: Fix sed incompatibility on Darwin
Date: Fri, 13 May 2022 17:36:24 +0000
Message-ID: <163989.c1126287570@nixpkgs.nixlore.dev>
In-Reply-To: <163989@nixpkgs.nixlore.dev>
References: <163989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163989#issuecomment-1126287570
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think #170903 has a fix for one of the failing tests (https://issues.dlang.org/show_bug.cgi?id=21919), so let's reduce the proclaimed goal of this PR abit and only fix the `sed` usage.

(commit content hasn't changed, just the commit message)
