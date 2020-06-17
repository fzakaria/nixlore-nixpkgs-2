From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Gns3: fix build and crash
Date: Wed, 17 Jun 2020 15:17:49 +0000
Message-ID: <90631.c645439429@nixpkgs.nixlore.dev>
In-Reply-To: <90631@nixpkgs.nixlore.dev>
References: <90631@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90631#issuecomment-645439429
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks!

It might be a good idea to merge the qt5Full patch despite the build still being broken as it's a very trivial fix and could then be cherry-picked to 20.03 whose (working) builds are also affected by the crash.
