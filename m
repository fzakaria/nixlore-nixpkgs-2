From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pyCA: 2.1 -> 4.5
Date: Wed, 10 May 2023 06:20:37 +0000
Message-ID: <230821.c1541417489@nixpkgs.nixlore.dev>
In-Reply-To: <230821@nixpkgs.nixlore.dev>
References: <230821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230821#issuecomment-1541417489
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I added a build for the UI and "attached" the UI path to the `static_folder` argument for the Flask server. This way, you can just start the ui with `pyca ui` and it'll work (I've tested this).
