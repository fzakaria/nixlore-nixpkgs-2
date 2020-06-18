From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulnerability roundup 85: transmission-2.94: 1 advisory [7.8]
Date: Thu, 18 Jun 2020 14:07:50 +0000
Message-ID: <91026.c646042771@nixpkgs.nixlore.dev>
In-Reply-To: <91026@nixpkgs.nixlore.dev>
References: <91026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91026#issuecomment-646042771
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- unstable nixpkgs is not affected (because 3.00 contains the fix)
- backporting the update seems too intrusive: https://github.com/NixOS/nixpkgs/pull/88701#issuecomment-639983188
- the upstream patch doesn't apply as-is: https://github.com/transmission/transmission/commit/2123adf8e5e
