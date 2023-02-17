From: "atemp" <atemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ddnet: 16.5 -> 16.7.2
Date: Fri, 17 Feb 2023 23:08:19 +0000
Message-ID: <212735.c1435380857@nixpkgs.nixlore.dev>
In-Reply-To: <212735@nixpkgs.nixlore.dev>
References: <212735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212735#issuecomment-1435380857
X-GitHub-Login: atemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

it seems that this update https://github.com/NixOS/nixpkgs/pull/212229 broke this version of DDNet for me, but when manually adding this https://github.com/NixOS/nixpkgs/pull/216391 it works again

the problem seems to be related to this: https://github.com/ddnet/ddnet/issues/6157
