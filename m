From: "amaxine" <amaxine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix decrypting credentials after update
Date: Fri, 26 May 2023 10:00:22 +0000
Message-ID: <233369.c1564135864@nixpkgs.nixlore.dev>
In-Reply-To: <233369@nixpkgs.nixlore.dev>
References: <233369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233369#issuecomment-1564135864
X-GitHub-Login: amaxine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not a fan of the approach Microsoft chose here (really should just make this functionality hard depend on a keyring), but I don't think replacing fake security with a plaintext is an improvement from any perspective other than just user experience.

Quick search implies code uses/used gnome-keyring at some point tho: https://github.com/microsoft/vscode/issues/115248
