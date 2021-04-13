From: "enderger" <enderger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lbry: init at 0.50.2
Date: Tue, 13 Apr 2021 02:41:09 +0000
Message-ID: <119281.c818389305@nixpkgs.nixlore.dev>
In-Reply-To: <119281@nixpkgs.nixlore.dev>
References: <119281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119281#issuecomment-818389305
X-GitHub-Login: enderger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Lacking meta section, and is extracting from the AppImage the best way to build this? It may unecessarily limit availability if upstream supports non x86_64 architectures.

I spent roughly 3 days trying to get electron-builder to work, but kept hitting roadblocks and ending up with an unwieldy solution. Also, packaging for OSX is not really viable, as Electron on MacOS uses a different file layout to Linux.

As for the meta issue, that is my fault, I didn't realize I hadn't ported that from the aforementioned from-source attempt.
