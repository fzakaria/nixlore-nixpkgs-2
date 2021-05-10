From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xfce.thunar: patch code execution vulnerability
Date: Mon, 10 May 2021 12:37:38 +0000
Message-ID: <122384.c836645673@nixpkgs.nixlore.dev>
In-Reply-To: <122384@nixpkgs.nixlore.dev>
References: <122384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122384#issuecomment-836645673
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NixOS 20.09 has Xfce-4.14, with thunar-1.8.15. The latest thunar release in this series is version 1.8.16.

thunar-4.16.x is for Xfce-4.16 (the current release), and thunar-4.17.x is the current development version, in preparation for the next Xfce release.

It is not clear to me weather thunar-1.8.x is also affected by this issue.

The provided patches cannot be applied to thunar-1.8.x, giving failures.
