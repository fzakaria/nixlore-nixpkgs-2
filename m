From: "Silver-Golden" <Silver-Golden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix broken genJqSecretsReplacementSnippet for jq 1.7
Date: Mon, 02 Oct 2023 00:59:48 +0000
Message-ID: <257932.c1742270916@nixpkgs.nixlore.dev>
In-Reply-To: <257932@nixpkgs.nixlore.dev>
References: <257932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257932#issuecomment-1742270916
X-GitHub-Login: Silver-Golden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This caught me out as this patch is not yet in -unstable so when I updated that input I kept getting errors.  
Switching over to ``nixpkgs.url = "nixpkgs/master";`` on a temp basis fixed it for me (thank you for the fix/patch)
