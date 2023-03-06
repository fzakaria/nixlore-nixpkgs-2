From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine: fix build failure on Darwin
Date: Mon, 06 Mar 2023 12:41:13 +0000
Message-ID: <219794.c1456063058@nixpkgs.nixlore.dev>
In-Reply-To: <219794@nixpkgs.nixlore.dev>
References: <219794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219794#issuecomment-1456063058
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`wine64Packages.minimal` fails because it doesn’t use MinGW, and Clang doesn’t support the options Wine needs.
