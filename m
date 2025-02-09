From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tridactyl native messenger does not work.
Date: Sun, 09 Feb 2025 03:33:19 +0000
Message-ID: <160113.c2646050141@nixpkgs.nixlore.dev>
In-Reply-To: <160113@nixpkgs.nixlore.dev>
References: <160113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160113#issuecomment-2646050141
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug probably comes from the fact that the extensions get stored as `<extentension>@nixos` which is not in the list of allowed extensions.
