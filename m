From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] installation-cd-base: fix eval
Date: Sun, 08 May 2022 08:48:35 +0000
Message-ID: <172040.c1120376883@nixpkgs.nixlore.dev>
In-Reply-To: <172040@nixpkgs.nixlore.dev>
References: <172040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172040#issuecomment-1120376883
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The old stateVersion was added here: https://github.com/NixOS/nixpkgs/commit/dd73ab00923a4b39fe7b3fbce31cadfd38d8177b 4 years ago to fix a warning, and it was presumably just set to "latest". The generated config sets itself to the latest correctly already, so that's not a problem.
