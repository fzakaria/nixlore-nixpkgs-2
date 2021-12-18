From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] atuin: set broken for aarch64-darwin
Date: Sat, 18 Dec 2021 08:47:15 +0000
Message-ID: <148544.c997171354@nixpkgs.nixlore.dev>
In-Reply-To: <148544@nixpkgs.nixlore.dev>
References: <148544@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148544#issuecomment-997171354
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

sandbox on darwin is sometimes broken. It probably tries to do something impure to check something for darwin. We should patch that and hardcode the check result on darwin.
