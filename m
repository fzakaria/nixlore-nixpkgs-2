From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.certifi: propgate cacert for its setup-hook
Date: Fri, 09 Dec 2022 13:05:05 +0000
Message-ID: <205295.c1344286439@nixpkgs.nixlore.dev>
In-Reply-To: <205295@nixpkgs.nixlore.dev>
References: <205295@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205295#issuecomment-1344286439
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-link: this is follow-up of PR #205127

I forgot that cross-compilation complicates it a bit, but perhaps it's OK not being perfect in there.  **If** our stdenv supported `propagatedCheckInputs`, I'd probably use it here as some improvement of that.
