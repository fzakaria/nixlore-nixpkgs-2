From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] zoom-us: 5.6.13632.0328 -> 5.6.16775.0418
Date: Thu, 22 Apr 2021 16:51:16 +0000
Message-ID: <120038.c825012600@nixpkgs.nixlore.dev>
In-Reply-To: <120038@nixpkgs.nixlore.dev>
References: <120038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120038#issuecomment-825012600
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The failure in 20.09 is not related to this backport. It's due to other changes made in the expression which weren't backported. With https://github.com/NixOS/nixpkgs/pull/120242 it should be fixed.
