From: "jvanbruegge" <jvanbruegge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] isabelle: Prebuild HOL session
Date: Wed, 12 Jan 2022 10:55:36 +0000
Message-ID: <154272.c1010914537@nixpkgs.nixlore.dev>
In-Reply-To: <154272@nixpkgs.nixlore.dev>
References: <154272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154272#issuecomment-1010914537
X-GitHub-Login: jvanbruegge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok, it is not really needed to fix this exception in the build. The heaps are still generated. So I'd say, merge this and I can fix this issue in the future by figuring out how to build `isabelle_setup` from source
