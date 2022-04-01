From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/22] tree-wide: fix unused installCheckPhase's (or be explicit about disabling them)
Date: Fri, 01 Apr 2022 13:44:01 +0000
Message-ID: <166730.c1085919499@nixpkgs.nixlore.dev>
In-Reply-To: <166730@nixpkgs.nixlore.dev>
References: <166730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166730#issuecomment-1085919499
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Absolutely! Definitely think this would be good for lint-y tools (was wondering the same while going through this haha).  cc https://github.com/jtojnar/nixpkgs-hammering as another candidate maybe :).  I think same goes for checkPhase/doCheck(/checkTarget/checkInputs)?  Ideally filtering out places where it's explicitly disabled in the expression, or to be robust in various language mkDerivation wrappers/builders.  But yes that would be great! :)
