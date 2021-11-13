From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging-next] libreoffice*: update and fix build
Date: Sat, 13 Nov 2021 10:11:45 +0000
Message-ID: <145589.c967990531@nixpkgs.nixlore.dev>
In-Reply-To: <145589@nixpkgs.nixlore.dev>
References: <145589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/145589#issuecomment-967990531
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think `libreoffice-qt` also needs the same override. Would it not be better to have icu69 being used inside the the libreoffice package rather than having it for all variants overridden in `all-packages.nix?`
