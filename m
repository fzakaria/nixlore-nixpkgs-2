From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixVersion.nix_2_3: Remove
Date: Tue, 24 Oct 2023 08:35:44 +0000
Message-ID: <204371.c1776766306@nixpkgs.nixlore.dev>
In-Reply-To: <204371@nixpkgs.nixlore.dev>
References: <204371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204371#issuecomment-1776766306
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

More generally, is there a tracking issue for moving Hydra to zstd? I'm actively working fulltime on cache _storage_ size reduction strategies, and _serving_ the cache as zstd would definitely help enable the techniques we're working on gathering data for. Further down the line, we would be able to reduce bandwidth use by serving through the same protocol we're working on for storage.
