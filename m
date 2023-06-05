From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-fallback-paths.nix: Create an update script
Date: Mon, 05 Jun 2023 12:21:09 +0000
Message-ID: <235463.c1576684778@nixpkgs.nixlore.dev>
In-Reply-To: <235463@nixpkgs.nixlore.dev>
References: <235463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235463#issuecomment-1576684778
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO it's a bit silly to have an update script for something that already gets output by the release script. Maybe it would help if the release script uploads the new fallback paths to the S3 bucket?
