From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] discord: use buildFHSUserEnv to avoid crashing
Date: Tue, 25 Aug 2020 07:41:36 +0000
Message-ID: <96246.c679860743@nixpkgs.nixlore.dev>
In-Reply-To: <96246@nixpkgs.nixlore.dev>
References: <96246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96246#issuecomment-679860743
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This probably should be using `buildFHSUserEnvBubblewrap` (see https://github.com/NixOS/nixpkgs/pull/55973).
