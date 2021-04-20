From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/hibernate: attempt to make slightly more robust
Date: Tue, 20 Apr 2021 10:42:26 +0000
Message-ID: <119587.c823173050@nixpkgs.nixlore.dev>
In-Reply-To: <119587@nixpkgs.nixlore.dev>
References: <119587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119587#issuecomment-823173050
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm no longer convinced this is the best approach.

I think for robustness, we should actually install NixOS like the installer tests (without some of the checking they do, since we assume the installer tests will do that), and then do the hibernation.
