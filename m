From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Prevent eval breakage in CUDA extensions
Date: Mon, 26 Sep 2022 04:29:56 +0000
Message-ID: <192958.c1257465273@nixpkgs.nixlore.dev>
In-Reply-To: <192958@nixpkgs.nixlore.dev>
References: <192958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192958#issuecomment-1257465273
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`a.attr or 1` defaults to 1 if attr doesn't exist, probably wanted that?
