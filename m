From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_nixos-unstable_blocked_on_evaluation_error_=E2=80=9Cerror:_?= =?utf-8?q?unexpected_EOF_reading_a_line=E2=80=9D?=
Date: Tue, 01 Mar 2022 09:09:27 +0000
Message-ID: <162317.c1055188799@nixpkgs.nixlore.dev>
In-Reply-To: <162317@nixpkgs.nixlore.dev>
References: <162317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162317#issuecomment-1055188799
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I wonder if that `limitedSupportedSystems` change broke it to
```
{UNKNOWN}: Died at /nix/store/19xkba2a2psaknwn09yi76sdmxm4l0d9-hydra-0.1.20220222.a254612/bin/.hydra-eval-jobset-wrapped line 802. at /nix/store/2d7iizyv1mkg6wklbsv92qzkq0vizn7j-hydra-perl-deps/lib/perl5/site_perl/5.34.0/Catalyst/Model/DBIC/Schema.pm line 526
```
