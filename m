From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoSubmodule with runVend gets stuck in a loop and eats all my disk space when trying to package Filecoin
Date: Tue, 24 Nov 2020 14:32:32 +0000
Message-ID: <104691.c733011643@nixpkgs.nixlore.dev>
In-Reply-To: <104691@nixpkgs.nixlore.dev>
References: <104691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/104691#issuecomment-733011643
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Applying a patch to remove the offending replace directive from go.mod does allow the build to proceed - I will open tickets with both vend and the filecoin project
