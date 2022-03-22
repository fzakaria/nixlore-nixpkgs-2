From: "ju1m" <ju1m@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/syncoid: don't delegate permissions to source's parent
Date: Tue, 22 Mar 2022 18:10:00 +0000
Message-ID: <165204.c1075463249@nixpkgs.nixlore.dev>
In-Reply-To: <165204@nixpkgs.nixlore.dev>
References: <165204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165204#issuecomment-1075463249
X-GitHub-Login: ju1m
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm trying to understand the problem, zfs is called on `.` only when the source does not exists, but the source must exists, right? So this PR is to improve the error message?
