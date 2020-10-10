From: "ruuda" <ruuda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.google_cloud_dataproc: Fix package by adding missing dependencies
Date: Sat, 10 Oct 2020 19:12:52 +0000
Message-ID: <100138.c706597658@nixpkgs.nixlore.dev>
In-Reply-To: <100138@nixpkgs.nixlore.dev>
References: <100138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100138#issuecomment-706597658
X-GitHub-Login: ruuda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think you might need to set `libcst` to `disabled = !isPy3k`;

You are right, it uses type annotations so it doesn’t parse on Python 2. Fixed, please take another look.
