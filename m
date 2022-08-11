From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avalonia-ilspy: fix copyDesktopItems use missing from initial review
Date: Thu, 11 Aug 2022 06:35:38 +0000
Message-ID: <185872.r1069233870@nixpkgs.nixlore.dev>
In-Reply-To: <185872@nixpkgs.nixlore.dev>
References: <185872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185872#pullrequestreview-1069233870
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

You should be able to just collapse the definition of the desktop item into the definition of the list, instead of needing an intermediate attribute.
