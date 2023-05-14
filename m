From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tauri-mobile: init at unstable-2023-04-25
Date: Sun, 14 May 2023 17:36:55 +0000
Message-ID: <228178.c1546956089@nixpkgs.nixlore.dev>
In-Reply-To: <228178@nixpkgs.nixlore.dev>
References: <228178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228178#issuecomment-1546956089
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bburdette thanks for coming by!
the templates thing should be fixed in the next version. I opened an issue upstream and they changed the reference to those.
I've got a PR in draft with the fix https://github.com/NixOS/nixpkgs/pull/231887
The problem is that with their latest release, their lockfile is not up to date. I could make another unstable upgrade, but I was waiting for them to release the next stable.
Could the codelldb thing be this ? https://github.com/vadimcn/codelldb
I'm happy to add any dependencies to the buildInputs that you think are needed.
