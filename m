From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/installation-device: add keyutils to extraDependencies
Date: Fri, 07 Jan 2022 02:51:59 +0000
Message-ID: <153724.c1007099102@nixpkgs.nixlore.dev>
In-Reply-To: <153724@nixpkgs.nixlore.dev>
References: <153724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153724#issuecomment-1007099102
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

wasn't sure whether that was the right one to add to; it felt like the problem wasn't limited to the installer tests since it tried to build things that should already be included in the installer closure. but since the problem seems to have resolved itself in the interim anyway, should we maybe close this one and have another look when the test breaks again? :confused:
