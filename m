From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] binutils: fix MinGW link failures with import libs
Date: Mon, 06 Mar 2023 13:06:02 +0000
Message-ID: <219831.c1456098747@nixpkgs.nixlore.dev>
In-Reply-To: <219831@nixpkgs.nixlore.dev>
References: <219831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219831#issuecomment-1456098747
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Wine build failures are expected due to a change that broke the build on Darwin. They’re fixed in #219794, which I had opened separately already.
