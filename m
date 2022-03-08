From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perl: rename name to pname
Date: Tue, 08 Mar 2022 11:29:43 +0000
Message-ID: <162236.c1061681054@nixpkgs.nixlore.dev>
In-Reply-To: <162236@nixpkgs.nixlore.dev>
References: <162236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162236#issuecomment-1061681054
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, its normal that this triggers a rebuild because the logic to combine pname+version to name is in nix so this is technically different but in reality it isn't.
