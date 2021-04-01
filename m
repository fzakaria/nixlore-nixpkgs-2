From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] buildMix: fix: initial try
Date: Thu, 01 Apr 2021 16:48:07 +0000
Message-ID: <112477.c812035822@nixpkgs.nixlore.dev>
In-Reply-To: <112477@nixpkgs.nixlore.dev>
References: <112477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112477#issuecomment-812035822
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nixpkgs-review or ofborg is not building any of those packages by default. I think we need recurseIntoAttrs somewhere but I am not sure where. Maybe https://github.com/NixOS/nixpkgs/pull/115246/files#diff-47bba45b2355a731c60917b1df71d696c8faf13cd40ca1415b4669470685d408R1472 can help you a bit?
