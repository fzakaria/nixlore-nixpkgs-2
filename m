From: "con-f-use" <con-f-use@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Failed to execute: 'mcomix'
Date: Tue, 20 Apr 2021 12:31:03 +0000
Message-ID: <119936.c823234548@nixpkgs.nixlore.dev>
In-Reply-To: <119936@nixpkgs.nixlore.dev>
References: <119936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119936#issuecomment-823234548
X-GitHub-Login: con-f-use
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, have seen it, will look into it, but little busy right now. First glance it seems, that we need the nix store path in `Exec=...` and, while we're at it in `Icon=...`, too. Thanks for reporting.
