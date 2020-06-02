From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] patchelf: increase the page size alignment on Aarch64 to support 64K pages
Date: Tue, 02 Jun 2020 02:03:16 +0000
Message-ID: <89317.c637223260@nixpkgs.nixlore.dev>
In-Reply-To: <89317@nixpkgs.nixlore.dev>
References: <89317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89317#issuecomment-637223260
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After a lot of rebuilding: I can confirm this leads to a minimal system which boots on both 4K pages and 64K pages configs, and the userland works well enough to build itself on either of the two configurations.
