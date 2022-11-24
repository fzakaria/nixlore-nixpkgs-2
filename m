From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildMozillaMach: use enableFeature instead of "inlining" it
Date: Thu, 24 Nov 2022 12:09:47 +0000
Message-ID: <202629.c1326364717@nixpkgs.nixlore.dev>
In-Reply-To: <202629@nixpkgs.nixlore.dev>
References: <202629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202629#issuecomment-1326364717
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To the record: the failure happened because [] has higher precedence than application function. Oh my.
