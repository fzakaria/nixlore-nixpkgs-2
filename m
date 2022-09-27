From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onnx: add Python support to runtime, package onnx-related Python packages
Date: Tue, 27 Sep 2022 18:06:34 +0000
Message-ID: <193188.r1122459495@nixpkgs.nixlore.dev>
In-Reply-To: <193188@nixpkgs.nixlore.dev>
References: <193188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193188#pullrequestreview-1122459495
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

should we be passing `python3` instead of `python3Packages`?, and just reference `python3.pkgs` for python modules?
