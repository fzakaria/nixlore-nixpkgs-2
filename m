From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zlib: 1.2.11 -> 1.2.12 (security, CVE-2018-25032)
Date: Thu, 31 Mar 2022 16:27:55 +0000
Message-ID: <166451.c1084817340@nixpkgs.nixlore.dev>
In-Reply-To: <166451@nixpkgs.nixlore.dev>
References: <166451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166451#issuecomment-1084817340
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are we sure we want to send this vulnerability through staging instead of sending it straight to master as a critical fix?  It's been very widely shared, and is zlib has a huge number of dependents, meanwhile it could take it a month or more to get through staging, since we just started a cycle.

I'm not advocating one way or the other, but want to make sure we make a considered decision.
cc @NixOS/security
