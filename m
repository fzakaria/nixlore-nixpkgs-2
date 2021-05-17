From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tests.kernel-config fails
Date: Mon, 17 May 2021 15:39:26 +0000
Message-ID: <123368.c842427284@nixpkgs.nixlore.dev>
In-Reply-To: <123368@nixpkgs.nixlore.dev>
References: <123368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123368#issuecomment-842427284
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the logic of merging has been changed recently hence the test is invalid, `yes` stopped winning over `no`, now it just creates a conflict. The test could be removed
