From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bcachefs-tools: fix PATH for mount script
Date: Tue, 22 Nov 2022 02:59:09 +0000
Message-ID: <175548.c1322962163@nixpkgs.nixlore.dev>
In-Reply-To: <175548@nixpkgs.nixlore.dev>
References: <175548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175548#issuecomment-1322962163
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if it's better to rename the file `mount.bcachefs`, the script doesn't work with `ash` currently, crashes on line 16.
