From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] libreoffice-fresh: 7.4.2.3 -> 7.5.2.2
Date: Sun, 02 Apr 2023 15:18:08 +0000
Message-ID: <221192.c1493370221@nixpkgs.nixlore.dev>
In-Reply-To: <221192@nixpkgs.nixlore.dev>
References: <221192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221192#issuecomment-1493370221
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that no package is using this `$dev` output - all dependents of libreoffice just use it as a program. Hence I removed it. If ofborg will build it successfully now, I'll test it locally and merge this PR.
