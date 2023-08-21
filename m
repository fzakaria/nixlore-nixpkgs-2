From: "sebastianblunt" <sebastianblunt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdu: pie for darwin builds
Date: Mon, 21 Aug 2023 12:09:01 +0000
Message-ID: <249722.c1686209365@nixpkgs.nixlore.dev>
In-Reply-To: <249722@nixpkgs.nixlore.dev>
References: <249722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249722#issuecomment-1686209365
X-GitHub-Login: sebastianblunt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not an expert on zig but I think the `pie` build option is specific to ncdu. It's defined in the ncdu build file, and at least minizign fails to build with `-Dpie=true`: `error: Invalid option: -Dpie`
