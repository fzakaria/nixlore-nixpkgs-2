From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] vulkan-validation-layers: fix bug related to XDG_DATA_DIRS
Date: Sun, 06 Dec 2020 19:10:58 +0000
Message-ID: <106085.c739548527@nixpkgs.nixlore.dev>
In-Reply-To: <106085@nixpkgs.nixlore.dev>
References: <106085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/106085#issuecomment-739548527
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The whole setup hook might not be needed after: https://github.com/NixOS/nixpkgs/pull/103501

You will just need `vulkan-validation-layers` listed as a `nativeBuildInput`
