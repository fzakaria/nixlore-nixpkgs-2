From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installer: Split `mkdir` mode into `chmod` command for clarity
Date: Thu, 13 Jul 2023 15:08:28 +0000
Message-ID: <236745.c1634418545@nixpkgs.nixlore.dev>
In-Reply-To: <236745@nixpkgs.nixlore.dev>
References: <236745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236745#issuecomment-1634418545
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

chmod is not being applied to every directory, so this is rather a no-op and leaves a brief moment where the directory has wrong permissions.
