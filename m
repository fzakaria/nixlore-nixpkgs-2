From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libsForQt5.qttools: Add option for building qdoc
Date: Wed, 28 Aug 2024 16:34:53 +0000
Message-ID: <245379.c2315807822@nixpkgs.nixlore.dev>
In-Reply-To: <245379@nixpkgs.nixlore.dev>
References: <245379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245379#issuecomment-2315807822
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

lupdate should be in .bin, which should not be depended on by other things, generally.
