From: "Oro" <Oro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Tue, 02 Feb 2021 20:04:27 +0000
Message-ID: <100655.c771940989@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-771940989
X-GitHub-Login: Oro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Addind `programs.steam.enable = true;` (and removing it from my packages just in case) plus validating and copying from your gitlab repos resulted in success!  
I was able to start Horizon Zero Dawn, which previously was not possible and could still start Ori and the Will of the Wisps. Again, this is on nvidia.
