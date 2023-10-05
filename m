From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] indent: 2.2.12 -> 2.2.13, add patches for CVE-2023-40305
Date: Thu, 05 Oct 2023 17:49:43 +0000
Message-ID: <256880.c1749383611@nixpkgs.nixlore.dev>
In-Reply-To: <256880@nixpkgs.nixlore.dev>
References: <256880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256880#issuecomment-1749383611
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out that other bug is pre-existing and a fix should be coming. In the meantime this fix won't make it worse and will fix the more serious OOB write.
