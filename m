From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-dephell: update Cargo.lock and switch to openssl 3
Date: Fri, 12 May 2023 19:56:52 +0000
Message-ID: <231514.c1546219492@nixpkgs.nixlore.dev>
In-Reply-To: <231514@nixpkgs.nixlore.dev>
References: <231514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231514#issuecomment-1546219492
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think one of the updates to curl-sys introduced dependencies on new frameworks, I've made it so it links against it instead of compiling the vendored curl
