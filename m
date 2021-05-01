From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Empty list leads to non-existent CapabilityBoundingSet
Date: Sat, 01 May 2021 18:51:38 +0000
Message-ID: <120617.c830677748@nixpkgs.nixlore.dev>
In-Reply-To: <120617@nixpkgs.nixlore.dev>
References: <120617@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/120617#issuecomment-830677748
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the value is not null apply toString.

This would require special handling for CapabilityBoundingSet though.
