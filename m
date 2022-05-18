From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] Add mingwW64-llvm cross-system.
Date: Wed, 18 May 2022 11:46:51 +0000
Message-ID: <171418.c1129908254@nixpkgs.nixlore.dev>
In-Reply-To: <171418@nixpkgs.nixlore.dev>
References: <171418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171418#issuecomment-1129908254
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you revert this merge, please? The second staging-next iteration for 22.05 has not yet started and LLVM is considered release critical, so potentially breaking changes are disallowed. See also https://github.com/NixOS/nixpkgs/issues/165792

I'd also like to have another look, didn't find the time in the last week unfortunately.
