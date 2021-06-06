From: "chuahou" <chuahou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdr: 4.2.3 -> 4.2.7
Date: Sun, 06 Jun 2021 16:12:22 +0000
Message-ID: <125970.c855422885@nixpkgs.nixlore.dev>
In-Reply-To: <125970@nixpkgs.nixlore.dev>
References: <125970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125970#issuecomment-855422885
X-GitHub-Login: chuahou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've also changed the use of `fetchurl` to `builtins.fetchTarball` since I've personally encountered the latter in more packages, but couldn't find any information on which is preferred now. Please let me know if I should revert to using `fetchurl`.
