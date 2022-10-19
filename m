From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] btrbk: Use sudo or doas based on configuration
Date: Wed, 19 Oct 2022 16:00:53 +0000
Message-ID: <191974.c1284242829@nixpkgs.nixlore.dev>
In-Reply-To: <191974@nixpkgs.nixlore.dev>
References: <191974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191974#issuecomment-1284242829
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the existing module is designed so that you can set you set another backend than btrfs-progs-sudo (see the function addDefaults) so this should not fail when neither sudo nor doas are set (but possibly it should check that the backend option is set by the user)
