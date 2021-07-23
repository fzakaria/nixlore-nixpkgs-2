From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: use named ref
Date: Fri, 23 Jul 2021 03:09:16 +0000
Message-ID: <130591.c885368417@nixpkgs.nixlore.dev>
In-Reply-To: <130591@nixpkgs.nixlore.dev>
References: <130591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130591#issuecomment-885368417
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the last PR in this series for now
https://github.com/NixOS/nixpkgs/pull/131163

Hopefully I can merge some of those.
The next series will be targetted at trying to bring a new shell to nixpkgs.
My last attempt was enabling strict errexit by default and I learned that as a first step it should not be needed. So I will just try to run with the new shell with exactly the same options.
All the fixes proposed come from trying to run with strict errexit. I'm not convinced they are an improvement (some of those make things more verbose), but it seems that they would be needed at some point trying to enable all features for a new shell. So I thought I would put forward those improvements first to surface disagreements early.
