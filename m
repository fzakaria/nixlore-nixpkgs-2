From: "quentinmit" <quentinmit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wireshark: build with QT 6
Date: Thu, 15 Jun 2023 21:38:53 +0000
Message-ID: <230307.c1593756142@nixpkgs.nixlore.dev>
In-Reply-To: <230307@nixpkgs.nixlore.dev>
References: <230307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230307#issuecomment-1593756142
X-GitHub-Login: quentinmit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just found this PR after I updated to 23.05; I was successfully using Wireshark on x86_64-darwin before this PR, but it now fails to build with an error in Qt 6. For now I'm just using an overlay to revert to qt5 - would you maybe consider having the package work with both?
