From: "Stupremee" <Stupremee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Document how to use cargo-binutils ?
Date: Sat, 08 May 2021 09:27:51 +0000
Message-ID: <122166.c835241823@nixpkgs.nixlore.dev>
In-Reply-To: <122166@nixpkgs.nixlore.dev>
References: <122166@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122166#issuecomment-835241823
X-GitHub-Login: Stupremee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the problem is, that you do not have cargo installed. Any tool from cargo-binutils will try to call cargo or rustc directly. I specifically did not include cargo or rustc in the dependencies because then you would have trouble using the right rust version. But you're right I should have documented it 😅
