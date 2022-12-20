From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pdal: 2.4.0 -> 2.4.3
Date: Tue, 20 Dec 2022 08:31:24 +0000
Message-ID: <205757.c1359000627@nixpkgs.nixlore.dev>
In-Reply-To: <205757@nixpkgs.nixlore.dev>
References: <205757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205757#issuecomment-1359000627
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @risicle for explanation, I understand this. Added dep on libtiff doesn't sound great, but on the other hand keeping old version while knowing there are bugs already fixed in new "bug fix" release doesn't look great either. I still lean in to taking small risk and always upgrading to the latest "bug fix" releases. Ideally, bug fix releases should only fix bugs without adding new features.
