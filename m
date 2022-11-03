From: "bnikolic" <bnikolic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] emacs: add tzdata as dependency and set tzdir env var
Date: Thu, 03 Nov 2022 10:40:56 +0000
Message-ID: <199163.c1301913344@nixpkgs.nixlore.dev>
In-Reply-To: <199163@nixpkgs.nixlore.dev>
References: <199163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199163#issuecomment-1301913344
X-GitHub-Login: bnikolic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, buildInputs was in case there is also a compile-time check for the timezones directory as is done in some other packages. But I've tested this and it seems there isn't, so I'll revise this to only wrap
