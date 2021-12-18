From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dotnet: fix createdump
Date: Sat, 18 Dec 2021 15:32:25 +0000
Message-ID: <150800.c997218565@nixpkgs.nixlore.dev>
In-Reply-To: <150800@nixpkgs.nixlore.dev>
References: <150800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150800#issuecomment-997218565
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change has broken dotnet on darwin. You cannot add a linux-only dependency to a package that is supposed to build on darwin. Fix in https://github.com/NixOS/nixpkgs/pull/151206
