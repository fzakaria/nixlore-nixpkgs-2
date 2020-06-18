From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gns3: fix build and crash
Date: Thu, 18 Jun 2020 16:08:02 +0000
Message-ID: <90631.c646128830@nixpkgs.nixlore.dev>
In-Reply-To: <90631@nixpkgs.nixlore.dev>
References: <90631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90631#issuecomment-646128830
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It might be a good idea to merge the qt5Full patch despite the build still being broken as it's a very trivial fix and could then be cherry-picked to 20.03 whose (working) builds are also affected by the crash.

Yes, that would be nice. However, a problem is that GNS3 doesn't always crash (even when `qt5Full` isn't installed). I think there should be a better solution than adding `qt5Full` (approx. 1.5 GB), but we didn't find one so far. I'll try to have a closer look at this. Did you test/consider any alternatives?
