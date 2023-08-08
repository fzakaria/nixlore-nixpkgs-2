From: "chasecaleb" <chasecaleb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IntelliJ Bundled Markdown Plugin Broken
Date: Tue, 08 Aug 2023 18:56:37 +0000
Message-ID: <247148.c1670133818@nixpkgs.nixlore.dev>
In-Reply-To: <247148@nixpkgs.nixlore.dev>
References: <247148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247148#issuecomment-1670133818
X-GitHub-Login: chasecaleb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can confirm this as well. Another way to check:
1. Open IntelliJ IDEA's settings (`ctrl+alt+s`)
2. On left-hand menu, go to Languages & Frameworks -> Markdown
3. Top of the Markdown settings area says "There are no available preview providers"

Also when running `idea-ultimate` from a terminal, this line of output looks suspicious: `2023-08-08 14:33:07,722 [   5709]   WARN - #c.i.u.j.JBCefApp - JCEF: minimum supported API version is 1.12, current is 1.10 (Use JBR bundled with the IDE)` (I'm using the default JBR, for the record).
