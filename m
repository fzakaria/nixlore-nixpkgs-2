From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xrootd: mark broken as the library / binary doesn't work
Date: Sat, 12 Nov 2022 10:40:36 +0000
Message-ID: <200748.c1312450930@nixpkgs.nixlore.dev>
In-Reply-To: <200748@nixpkgs.nixlore.dev>
References: <200748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200748#issuecomment-1312450930
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

makeWrapper is probably not going to cut it for using with ROOT. Let's ship it with RPATH instead.
