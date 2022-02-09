From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.11] Falkon: 3.1.0 -> 3.2.0
Date: Wed, 09 Feb 2022 13:29:03 +0000
Message-ID: <158777.c1033762371@nixpkgs.nixlore.dev>
In-Reply-To: <158777@nixpkgs.nixlore.dev>
References: <158777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158777#issuecomment-1033762371
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The falkon package on 21.11 is currently broken due to relying on Qt5.14 which kde-frameworks has been marked broken for. Therefore, I dont believe that this is a breaking change and is fit for a backport (unless someone is actually relying on falkon being broken :p)
