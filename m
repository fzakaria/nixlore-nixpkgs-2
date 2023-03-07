From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libre: use cmake for configurePhase
Date: Tue, 07 Mar 2023 10:31:34 +0000
Message-ID: <218518.c1457930065@nixpkgs.nixlore.dev>
In-Reply-To: <218518@nixpkgs.nixlore.dev>
References: <218518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/218518#issuecomment-1457930065
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> What about removing `makeFlags`?

cmake is a `configurePhase` alternative; the `buildPhase` still uses `makeFlags`.
