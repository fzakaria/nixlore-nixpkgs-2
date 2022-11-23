From: "yrd" <yrd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] winbox: fix startup of the application
Date: Wed, 23 Nov 2022 16:39:18 +0000
Message-ID: <202518.r1191984306@nixpkgs.nixlore.dev>
In-Reply-To: <202518@nixpkgs.nixlore.dev>
References: <202518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202518#pullrequestreview-1191984306
X-GitHub-Login: yrd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Good catch! Although you can use `wine.meta.mainProgram` instead:
