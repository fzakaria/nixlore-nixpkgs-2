From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvm_13: drop out-of-date armv7l
Date: Fri, 10 Dec 2021 10:30:54 +0000
Message-ID: <150022.c990825227@nixpkgs.nixlore.dev>
In-Reply-To: <150022@nixpkgs.nixlore.dev>
References: <150022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150022#issuecomment-990825227
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I suspect this is the correct solution. This builds for me both "natively" (armv7l vm on an aarch64 host) and cross (aarch64->armv7l). The original ticket (#87419) didn't have much justification, and I'm starting to think it was working around a symptom which is no longer a problem.
