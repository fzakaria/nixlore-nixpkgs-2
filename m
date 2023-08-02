From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] firefox-{,bin-}unwrapped: 115.0.3 -> 116.0; firefox-esr-102-unwrapped: 102.13.0esr -> 102.14.0esr; firefox-esr-115-unwrapped: 115.0.3esr -> 115.1.0esr
Date: Wed, 02 Aug 2023 04:52:30 +0000
Message-ID: <246454.c1661492899@nixpkgs.nixlore.dev>
In-Reply-To: <246454@nixpkgs.nixlore.dev>
References: <246454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/246454#issuecomment-1661492899
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

However, our `speechd` package currently depends on 2/3 GB of data, so we surely don't want to pull that into `firefox` closure by default.  EDIT: optional dependency via the wrapper might be viable, though.
