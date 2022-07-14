From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsof: 4.94.0 -> 4.95.0
Date: Thu, 14 Jul 2022 19:19:05 +0000
Message-ID: <179945.c1184809379@nixpkgs.nixlore.dev>
In-Reply-To: <179945@nixpkgs.nixlore.dev>
References: <179945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179945#issuecomment-1184809379
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure probably started with https://github.com/NixOS/nixpkgs/pull/110571. I partially fixed it in https://github.com/NixOS/nixpkgs/pull/177141, but I had no chance to build-test it on darwin.

If you have access to darwin can you write a similar PR against nixpkgs's `staging-next` that pulls in your pending patches into `lsof`?
