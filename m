From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] composable_kernel: wat
Date: Mon, 05 Jun 2023 16:09:00 +0000
Message-ID: <236057.c1577084045@nixpkgs.nixlore.dev>
In-Reply-To: <236057@nixpkgs.nixlore.dev>
References: <236057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236057#issuecomment-1577084045
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Turns out it got broken by this glibc change: 

https://git.savannah.gnu.org/gitweb/?p=coreutils.git;a=blob;f=NEWS;h=3d19c3bad44f7d21446561449abd07f3794ff0c0;hb=HEAD#l171
