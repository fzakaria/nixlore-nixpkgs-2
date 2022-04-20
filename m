From: "lassulus" <lassulus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wpa_supplicant: fix withDbus=false build
Date: Wed, 20 Apr 2022 22:24:27 +0000
Message-ID: <148811.c1104516988@nixpkgs.nixlore.dev>
In-Reply-To: <148811@nixpkgs.nixlore.dev>
References: <148811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148811#issuecomment-1104516988
X-GitHub-Login: lassulus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

had to revert in https://github.com/NixOS/nixpkgs/commit/7e69870247ae3c8e0782c7bc0c19c96427122c4c since withDbus was apparently removed
