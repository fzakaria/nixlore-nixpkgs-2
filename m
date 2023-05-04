From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] go-musicfox: add nix-update-script to passthru
Date: Thu, 04 May 2023 09:18:06 +0000
Message-ID: <229853.c1534373365@nixpkgs.nixlore.dev>
In-Reply-To: <229853@nixpkgs.nixlore.dev>
References: <229853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229853#issuecomment-1534373365
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like massive overkill. I would expect a one-line change like `passthru.updateScript = nix-update-script { };`.
