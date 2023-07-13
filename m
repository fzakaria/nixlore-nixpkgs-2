From: "GeopJr" <GeopJr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] collision: init at 3.5.0
Date: Thu, 13 Jul 2023 15:18:18 +0000
Message-ID: <242681.c1634434440@nixpkgs.nixlore.dev>
In-Reply-To: <242681@nixpkgs.nixlore.dev>
References: <242681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242681#issuecomment-1634434440
X-GitHub-Login: GeopJr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM overall! Ideally gi-crystal would move into its own package, decoupled from Collision, as other gtk4 + Crystal apps might be packaged for nix in the future (like https://github.com/hugopl/tijolo and https://github.com/hugopl/rtfm), each with their own dependencies (not just libadwaita)
