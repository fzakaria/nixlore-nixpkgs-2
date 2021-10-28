From: "makefu" <makefu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to fetch Rust/Cargo dependencies through TLS-intercepting proxy
Date: Thu, 28 Oct 2021 14:19:34 +0000
Message-ID: <89526.c953894653@nixpkgs.nixlore.dev>
In-Reply-To: <89526@nixpkgs.nixlore.dev>
References: <89526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/89526#issuecomment-953894653
X-GitHub-Login: makefu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey all, i may be alone with this issue but i still do not have a good solution for it. Overriding either `cacert` or `cargo` is no option for me as this means the system will essentially build everything from scratch.
Has anyone a solution (e.g. overriding only the rust environment or something )?
Cheers!
