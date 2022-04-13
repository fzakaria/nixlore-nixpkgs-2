From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qca-qt5: 2.3.1 -> 2.3.4
Date: Wed, 13 Apr 2022 15:56:50 +0000
Message-ID: <168159.c1098221546@nixpkgs.nixlore.dev>
In-Reply-To: <168159@nixpkgs.nixlore.dev>
References: <168159@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/168159#issuecomment-1098221546
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Understood -- the macOS SDK issue is definitely becoming a real drag, particularly for anything relying on Qt! Per your recommendation, I assume just creating a 2.3.2 derivation and marking the current one as broken means that the majority of users can just ignore the darwin need for an old version, while darwin sorts out its own issues.
