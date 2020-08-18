From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] chromium: prefer VMS with 'big-parallel'
Date: Tue, 18 Aug 2020 13:43:43 +0000
Message-ID: <95721.r469468866@nixpkgs.nixlore.dev>
In-Reply-To: <95721@nixpkgs.nixlore.dev>
References: <95721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95721#pullrequestreview-469468866
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is already set for `chromium.browser` (the real build, `chromium` is just the wrapper) in `browser.nix`. AFAIK that should be sufficient (but I never verified if it actually works as expected).
