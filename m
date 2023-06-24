From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-pgrx: 0.9.5 -> 0.9.6
Date: Sat, 24 Jun 2023 19:26:47 +0000
Message-ID: <239576.c1605699592@nixpkgs.nixlore.dev>
In-Reply-To: <239576@nixpkgs.nixlore.dev>
References: <239576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239576#issuecomment-1605699592
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda hey thanks for coming here!

Just a heads up, currently every patch release of pgrx is backwards incompatible. This pretty much makes it impossible to package dependent crates. I think its best to only provide up to date pgrx for now, but it might change in the future. Especially/i would like to make postgresml available one day. Just letting you know the future plans.
