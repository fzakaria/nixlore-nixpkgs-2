From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "firejail: Remove symlink check patch"
Date: Fri, 24 Sep 2021 12:08:50 +0000
Message-ID: <139297.c926574517@nixpkgs.nixlore.dev>
In-Reply-To: <139297@nixpkgs.nixlore.dev>
References: <139297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139297#issuecomment-926574517
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS `/etc/hosts` is always a root owned symlink into read-only root owned store file. Outside NixOS you need non-trivial manual actions to get setuid firejail from Nixpkgs. In what circumstances you are unsure about the impact?
