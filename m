From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/dendrite: change database defaults
Date: Mon, 16 May 2022 08:02:06 +0000
Message-ID: <173131.c1127354586@nixpkgs.nixlore.dev>
In-Reply-To: <173131@nixpkgs.nixlore.dev>
References: <173131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173131#issuecomment-1127354586
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As discussed in https://github.com/NixOS/nixpkgs/pull/172988#issuecomment-1126987469, the new behavior should be guarded behind a stateVersion, the default of sqlite should be kept for old installations.
