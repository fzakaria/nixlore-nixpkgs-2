From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: Prebuild HOL session
Date: Wed, 19 Jan 2022 15:56:37 +0000
Message-ID: <154272.c1016609384@nixpkgs.nixlore.dev>
In-Reply-To: <154272@nixpkgs.nixlore.dev>
References: <154272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154272#issuecomment-1016609384
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The approach of #115339 does not work any more with Isabelle2021-1. To fix the error it would require recompiling the `isabelle_setup` component and I have not found out how. The HOL build needs the bash input.
