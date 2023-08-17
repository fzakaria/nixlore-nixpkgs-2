From: "Mikilio" <Mikilio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Cargo packages
Date: Thu, 17 Aug 2023 11:51:00 +0000
Message-ID: <249306.c1682149148@nixpkgs.nixlore.dev>
In-Reply-To: <249306@nixpkgs.nixlore.dev>
References: <249306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/249306#issuecomment-1682149148
X-GitHub-Login: Mikilio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just performed a bisect and found the first bad commit. Upon the first look I'm really confused why this breaks cargo packages, but here it is b511178745c2b8bf8c65247d7e3851de38dffcd5
