From: "stephank" <stephank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Avoid hardcoding toolchains in build tools / compilers
Date: Tue, 09 Aug 2022 06:31:33 +0000
Message-ID: <185742.c1208969111@nixpkgs.nixlore.dev>
In-Reply-To: <185742@nixpkgs.nixlore.dev>
References: <185742@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185742#issuecomment-1208969111
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You mention in https://github.com/NixOS/nixpkgs/pull/181431#issuecomment-1208752976 you'd like a detection mechanism not specific to Nix, but I'm not sure what that would look like. For example, in the cmake case, upstream hardcodes FHS, so anything we do is going to be Nix-specific, I think. Do you maybe have an example of something that does things 'right' in this case? (Or do we just need upstream support?)
