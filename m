From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rawtherapee: 5.8 -> 5.9
Date: Wed, 01 Feb 2023 19:39:43 +0000
Message-ID: <214033.c1412621740@nixpkgs.nixlore.dev>
In-Reply-To: <214033@nixpkgs.nixlore.dev>
References: <214033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214033#issuecomment-1412621740
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For the darwin failure, `"-DCMAKE_OSX_DEPLOYMENT_TARGET=${stdenv.hostPlatform.darwinMinVersion}"`.
