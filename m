From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Staging next
Date: Mon, 15 Mar 2021 07:25:52 +0000
Message-ID: <115435.c799182747@nixpkgs.nixlore.dev>
In-Reply-To: <115435@nixpkgs.nixlore.dev>
References: <115435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115435#issuecomment-799182747
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC does not define any criteria.
Typically, what is checked is:
- https://hydra.nixos.org/job/nixpkgs/staging-next/unstable is green
- amount of failures < N, where N can change over time as the set grows. Looking at last month, the failures were at best around 4000.
- if more failures, there are likely important failures in one or more of the sub package sets

NixOS is unfortunately not tested on Hydra.
