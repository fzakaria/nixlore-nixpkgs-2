From: "azahi" <azahi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: make kernel packages overridable
Date: Wed, 17 May 2023 12:46:25 +0000
Message-ID: <230498.c1551328615@nixpkgs.nixlore.dev>
In-Reply-To: <230498@nixpkgs.nixlore.dev>
References: <230498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230498#issuecomment-1551328615
X-GitHub-Login: azahi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was it intentional to mark kernel packages broken on all versions except `linux_6_1` and `linux_6_2`? Setting anything other than these two (e.g. the most recent kernel) now prevents me from building my system without allowing broken packages. Setting `boot.zfs.enableUnstable = true` doesn't help at all. This used to work before :(
