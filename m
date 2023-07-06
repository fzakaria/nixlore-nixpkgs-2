From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pdm: 2.7.0 -> 2.7.4
Date: Thu, 06 Jul 2023 13:00:14 +0000
Message-ID: <241909.c1623639486@nixpkgs.nixlore.dev>
In-Reply-To: <241909@nixpkgs.nixlore.dev>
References: <241909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241909#issuecomment-1623639486
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is caused by python merging passthru.updateScript into the derivation instead of into passthru itself. Please see if #241922 fixes that.
