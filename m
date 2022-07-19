From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dive: fix build
Date: Tue, 19 Jul 2022 13:12:17 +0000
Message-ID: <182046.c1189036654@nixpkgs.nixlore.dev>
In-Reply-To: <182046@nixpkgs.nixlore.dev>
References: <182046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182046#issuecomment-1189036654
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Going to revert this because it is a darwin only issue. The project needs a bump of ``golang.org/x/sys``.
