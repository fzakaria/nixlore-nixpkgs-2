From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] rust: bindgen fixes
Date: Fri, 08 Apr 2022 05:56:57 +0000
Message-ID: <167499.c1092468002@nixpkgs.nixlore.dev>
In-Reply-To: <167499@nixpkgs.nixlore.dev>
References: <167499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167499#issuecomment-1092468002
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, that's fine. Bindgen will try to reformat the generated code with the user's Rustfmt, but we don't care, since there's no user.
