From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [Backport release-21.11] types.singleLineStr: strings that don't contain '\n'
Date: Tue, 25 Jan 2022 19:38:54 +0000
Message-ID: <156073.c1021541982@nixpkgs.nixlore.dev>
In-Reply-To: <156073@nixpkgs.nixlore.dev>
References: <156073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156073#issuecomment-1021541982
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backporting this can break evaluation, which can be surprising.
