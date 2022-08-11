From: "MatthewCroughan" <MatthewCroughan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tedicross: 0.8.7 -> 0.11.2
Date: Thu, 11 Aug 2022 07:55:51 +0000
Message-ID: <186057.c1211663190@nixpkgs.nixlore.dev>
In-Reply-To: <186057@nixpkgs.nixlore.dev>
References: <186057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186057#issuecomment-1211663190
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding nodejs-16_x instead of node 14, in the wrapper in `overrides.nix` fixes the package. Additionally, the `main.js` was moved to `dist`.
