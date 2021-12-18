From: "ymatsiuk" <ymatsiuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teleport: 7.3.2 -> 8.0.6
Date: Sat, 18 Dec 2021 16:16:36 +0000
Message-ID: <149085.c997225152@nixpkgs.nixlore.dev>
In-Reply-To: <149085@nixpkgs.nixlore.dev>
References: <149085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/149085#issuecomment-997225152
X-GitHub-Login: ymatsiuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinas could you please add `doCheck = !stdenv.isDarwin` section. It builds fine on my Mac, but not tests 🤷
