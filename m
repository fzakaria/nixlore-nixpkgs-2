From: "kuruczgy" <kuruczgy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] edk2-uefi-shell: fix build when sandboxing is disabled on x86_64-darwin
Date: Tue, 10 Dec 2024 21:35:33 +0000
Message-ID: <201095.c2532940095@nixpkgs.nixlore.dev>
In-Reply-To: <201095@nixpkgs.nixlore.dev>
References: <201095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201095#issuecomment-2532940095
X-GitHub-Login: kuruczgy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisected to bef3f40f05fbea6154967ff638d4e194f1a7d251, I guess the new version somehow exposed this issue? Anyway, I will stop spamming this old PR now and submit the fix.
