From: "brokenpylons" <brokenpylons@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Thu, 09 May 2024 14:22:32 +0000
Message-ID: <243448.c2102763480@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2102763480
X-GitHub-Login: brokenpylons
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FlafyDev In my last attempt I copied the artifacts directory to flutter root. That "solved" the relative references and symbolic link issues in https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-1661140054

The issue that remained was that the Flutter executable copied from the store was still read-only.
