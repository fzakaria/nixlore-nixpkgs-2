From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: llvmPackages_15: missing libffi.so.8 at runtime
Date: Tue, 07 Feb 2023 22:23:05 +0000
Message-ID: <214282.c1421547889@nixpkgs.nixlore.dev>
In-Reply-To: <214282@nixpkgs.nixlore.dev>
References: <214282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214282#issuecomment-1421547889
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`staging-next` does have an incomplete cache. If you are accessing at inopportunate time you might catch a few rebuilds. You can pick a specific commit from https://hydra.nixos.org/jobset/nixpkgs/staging-next with most builds done. Most recent it yesterday's  5b5def9
