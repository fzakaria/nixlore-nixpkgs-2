From: "phip1611" <phip1611@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: keep kernel config after build
Date: Thu, 13 Jul 2023 07:46:24 +0000
Message-ID: <232859.c1633737458@nixpkgs.nixlore.dev>
In-Reply-To: <232859@nixpkgs.nixlore.dev>
References: <232859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232859#issuecomment-1633737458
X-GitHub-Login: phip1611
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't have a strong opinion here, it is just a suggestion for simpler investigations of an annoying Linux build problem - especially when handling with config input files (`manualConfig` attribute).

To me it was very helpful to debug https://github.com/NixOS/nixpkgs/pull/232861
