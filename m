From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Sat, 15 Jan 2022 23:25:26 +0000
Message-ID: <152626.c1013770447@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1013770447
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some errors I am getting after running make with `-j1`.

unpacking 'https://github.com/nix-community/emacs-overlay/archive/master.tar.gz'...
these derivations will be built:
  /nix/store/3y7ca3k044jmy1pn00ry6f50ylx6fvjj-cockroach-21.2.4.drv
building '/nix/store/3y7ca3k044jmy1pn00ry6f50ylx6fvjj-cockroach-21.2.4.drv'...
unpacking sources
unpacking source archive /nix/store/az3w00b0pd91i2wwwffb7i56sdgzdbfq-cockroach-v21.2.4.src.tgz
source root is cockroach-v21.2.4
setting SOURCE_DATE_EPOCH to timestamp 1641841398 of file cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/pkg/ui/assets.oss.installed
patching sources
applying patch /nix/store/4yi8xj9zcx9dmjxpcilp28akzkmwbxd4-remove_make_flags.patch
patching file src/github.com/cockroachdb/cockroach/Makefile
patching script interpreter paths in .
./src/github.com/cockroachdb/cockroach/scripts/azworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/bench: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/diff-example.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/purge-terraform.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/verify-release-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/plandiff: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/log2html.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/roachtest-gobench.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/pprof: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/torch: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/ls-files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/localmetrics/import-csv.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/scripts/goescape: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/tag-custom-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/git-blame-stats.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/scripts/winworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/deplicense.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/gceworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/scripts/authors.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/tools/bazel: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/acceptance/testdata/psql/test-psql.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/acceptance/testdata/psql/test-psql-unix.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/acceptance/testdata/psql/test-psql-notls.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/acceptance/prepare.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/acceptance/compose/gss/kdc/start.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/acceptance/compose/gss/psql/start.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/acceptance/compose/gss/python/start.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/acceptance/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/cmd/roachtest/roachstress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/cmd/roachprod/docker/entrypoint.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/cmd/roachprod/docker/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/cmd/roachprod/docker/push.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/cmd/bazci/testdata/bazel-bin/pkg/cmd/fake_bin/fake_bin_/fake_bin: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/geo/wkt/generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/geo/geomfn/bench.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/compose/prepare.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/compose/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/util/leaktest/add-leaktest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/util/leaktest/check-leaktest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/util/fsm/gen/reports.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/util/interval/generic/gen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/ui/workspaces/db-console/scripts/font-gen: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/security/securitytest/test_certs/regenerate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/roachprod/install/scripts/start_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/sql/pgwire/pgcode/generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/pkg/sql/parser/help_gen_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/sql/parser/sql-gen.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/sql/catalog/catalogkv/testdata/unwrap_validation/fkupgrade/generate.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/sql/opt/testutils/opttester/testfixtures/rewrite_stats.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/pkg/ccl/sqlproxyccl/run_proxy.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-random-syntax.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-nightly-pebble-metamorphic.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-assert-clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-testrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bootstrap/bootstrap-ssd.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bootstrap/install-azure-cli.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bootstrap/bootstrap-debian.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bootstrap/autoshutdown.cron.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bootstrap/bootstrap-unison.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/testrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/maybe_stressrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/lint_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/maybe_stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/unit_tests_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/unit_tests.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/lint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/bench_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/testrace_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/bench.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/tests/maybe_stress_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/builds/build_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/builds/build_linux_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/builds/build_windows_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/builds/build_linux_arm64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity/cockroach/ci/builds/build_macos_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-testlogic-verbose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/go-version-check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-publish-s3-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/verify-archive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-verify-archive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-weekly-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bazelutil/bazel-generate.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bazelutil/check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bazelutil/generate_redact_safe.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bazelutil/stamp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/deploy/cockroach.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-mark-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-mark-build-internal-rc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-publish-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-make-and-publish-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-mark-build-qualified.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-update-latest-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-roachtest-qualification.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-publish-redhat-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-mark-build-internal-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/release/teamcity-mark-as-tested.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-publish-artifacts.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/toolchains/toolchainbuild/buildtoolchains.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/toolchains/toolchainbuild/perform-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-rebuild-agent.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/builder/mkrelease.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/builder/entrypoint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-urlcheck.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/disable-hyperv-timesync.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-roachtest-invoke.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-compile-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-docs-issue-generation.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-build-test-binary.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-build-toolchains.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-nightly-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-compile-builds.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-testlogicrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-trigger.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-reset-nightlies.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-compose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-maybe-stressrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-bless-provisional-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-check-genfiles.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/werror.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/bazelbuilder/autom4te: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-maybe-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-nightly-pebble.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-local-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-roachtest-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/node-run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-sqllogictest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-go-test-precompiled.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-acceptance.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-test-deadlock.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/vendor_rebuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/teamcity-bench.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/build/builder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/githooks/post-checkout: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/githooks/prepare-commit-msg: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/githooks/post-rewrite: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/githooks/post-merge: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/githooks/commit-msg: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/cloud/kubernetes/demo.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/c-deps/geos/tools/findclassfiles: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/geos/tools/ci/script_autotools.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./src/github.com/cockroachdb/cockroach/c-deps/geos/tools/ci/script_cmake.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./src/github.com/cockroachdb/cockroach/c-deps/geos/tools/ci/script.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./src/github.com/cockroachdb/cockroach/c-deps/geos/tools/astyle.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/geos/debian/rules: interpreter directive changed from "#!/usr/bin/make -f" to "/nix/store/ba439awj33pw4l4bj95k4dy58nx69b8v-gnumake-4.3/bin/make -f"
./src/github.com/cockroachdb/cockroach/c-deps/geos/debian/makedoc: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/geos/tests/xmltester/safe_to_xml.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/geos/tests/xmltester/JTSXMLTester.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/geos/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/geos/doc/example.tosql: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/lib/krb5/krb/transit-tests: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/lib/rpc/unit-test/rpc_test_setup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kdc/rtscript: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/scripts/inst-hdrs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/cli/k5srvutil.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/testing/scripts/find-make.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/testing/scripts/init_db: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/testing/scripts/start_servers: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/testing/scripts/env-setup.shin: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/testing/scripts/stop_servers: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/testing/scripts/stop_servers_local: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/kadmin/testing/scripts/start_servers_local: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/config/ren2long: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/config/mkinstalldirs: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/config/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/config/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/config/move-if-changed: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/config/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/check-ac-syms: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/getsyms: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/krb5-send-pr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/lndir: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/trim-valgrind-logs: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/mkrel: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/ss/config_script: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/ss/mk_cmds.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/et/compile_et.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/util/et/config_script: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/tests/dejagnu/pkinit-certs/make-certs.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh -e"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/tests/dejagnu/proxy-certs/make-certs.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh -e"
./src/github.com/cockroachdb/cockroach/c-deps/krb5/src/build-tools/krb5-config.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/proj/src/runmultistresstest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/proj/travis/add_deploy_key.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/c-deps/proj/travis/before_install.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/c-deps/proj/travis/docker.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/c-deps/proj/travis/build_docs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/c-deps/proj/travis/deploy_website.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/c-deps/proj/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/build-aux/install-sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/build-aux/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/build-aux/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/coverage.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/jemalloc_mangle.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/jemalloc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/private_namespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/smoothstep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/size_classes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/public_unnamespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/private_unnamespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/public_namespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/jemalloc_rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/libedit/missing: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/libedit/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/libedit/compile: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/libedit/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/libedit/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/c-deps/libedit/depcomp: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./src/github.com/cockroachdb/cockroach/monitoring/demo/config/roach-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./src/github.com/cockroachdb/cockroach/dev: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
configuring
building
make -C src/github.com/cockroachdb/cockroach buildoss
make[1]: Entering directory '/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach'
GOPATH set to /build/cockroach-v21.2.4
bash: line 1: git: command not found
Detected change in build system. Rebooting make.
GOPATH set to /build/cockroach-v21.2.4
bash: line 1: git: command not found
cd /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc && autoconf
rm -rf /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/jemalloc
mkdir -p /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/jemalloc
cd /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/jemalloc && /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/configure   --enable-prof
checking for xsltproc... false
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether compiler is cray... no
checking whether compiler supports -std=gnu11... yes
checking whether compiler supports -Wall... yes
checking whether compiler supports -Werror=declaration-after-statement... yes
checking whether compiler supports -Wshorten-64-to-32... no
checking whether compiler supports -Wsign-compare... yes
checking whether compiler supports -pipe... yes
checking whether compiler supports -g3... yes
checking how to run the C preprocessor... gcc -E
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking whether byte ordering is bigendian... no
checking size of void *... 8
checking size of int... 4
checking size of long... 8
checking size of long long... 8
checking size of intmax_t... 8
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking whether pause instruction is compilable... yes
checking for ar... ar
checking for malloc.h... yes
checking whether malloc_usable_size definition can use const argument... no
checking for library containing log... -lm
checking whether __attribute__ syntax is compilable... yes
checking whether compiler supports -fvisibility=hidden... yes
checking whether compiler supports -Werror... yes
checking whether compiler supports -herror_on_warning... no
checking whether tls_model attribute is compilable... yes
checking whether compiler supports -Werror... yes
checking whether compiler supports -herror_on_warning... no
checking whether alloc_size attribute is compilable... yes
checking whether compiler supports -Werror... yes
checking whether compiler supports -herror_on_warning... no
checking whether format(gnu_printf, ...) attribute is compilable... yes
checking whether compiler supports -Werror... yes
checking whether compiler supports -herror_on_warning... no
checking whether format(printf, ...) attribute is compilable... yes
checking for a BSD-compatible install... /nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin/install -c
checking for ranlib... ranlib
checking for ld... /nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/ld
checking for autoconf... /nix/store/khilbv2w0ixj55clcpsjzpaq0l1bhh2j-autoconf-2.71/bin/autoconf
checking for memalign... yes
checking for valloc... yes
checking whether compiler supports -O3... yes
checking whether compiler supports -funroll-loops... yes
checking for unwind.h... yes
checking for _Unwind_Backtrace in -lgcc... yes
checking configured backtracing method... libgcc
checking for sbrk... yes
checking whether utrace(2) is compilable... no
checking whether valgrind is compilable... no
checking whether a program using __builtin_unreachable is compilable... yes
checking whether a program using __builtin_ffsl is compilable... yes
checking LG_PAGE... 12
Missing VERSION file, and unable to generate it; creating bogus VERSION
checking for pthread.h... yes
checking for pthread_create in -lpthread... yes
checking whether pthread_atfork(3) is compilable... yes
checking for library containing clock_gettime... none required
checking whether clock_gettime(CLOCK_MONOTONIC_COARSE, ...) is compilable... yes
checking whether clock_gettime(CLOCK_MONOTONIC, ...) is compilable... yes
checking whether mach_absolute_time() is compilable... no
checking whether compiler supports -Werror... yes
checking whether syscall(2) is compilable... yes
checking for secure_getenv... yes
checking for issetugid... no
checking for _malloc_thread_cleanup... no
checking whether Darwin OSSpin*() is compilable... no
checking for _pthread_mutex_init_calloc_cb... no
checking for TLS... yes
checking whether C11 atomics is compilable... yes
checking whether atomic(9) is compilable... no
checking whether Darwin OSAtomic*() is compilable... no
checking whether madvise(2) is compilable... yes
checking whether madvise(..., MADV_FREE) is compilable... yes
checking whether madvise(..., MADV_DONTNEED) is compilable... yes
checking whether madvise(..., MADV_[NO]HUGEPAGE) is compilable... yes
checking whether to force 32-bit __sync_{add,sub}_and_fetch()... no
checking whether to force 64-bit __sync_{add,sub}_and_fetch()... no
checking for __builtin_clz... yes
checking whether Darwin os_unfair_lock_*() is compilable... no
checking whether glibc malloc hook is compilable... yes
checking whether glibc memalign hook is compilable... yes
checking whether pthreads adaptive mutexes is compilable... yes
checking for _Bool... yes
checking for stdbool.h that conforms to C99... no
configure: creating ./config.status
config.status: creating Makefile
config.status: creating jemalloc.pc
config.status: creating doc/html.xsl
config.status: creating doc/manpages.xsl
config.status: creating doc/jemalloc.xml
config.status: creating include/jemalloc/jemalloc_macros.h
config.status: creating include/jemalloc/jemalloc_protos.h
config.status: creating include/jemalloc/jemalloc_typedefs.h
config.status: creating include/jemalloc/internal/jemalloc_internal.h
config.status: creating test/test.sh
config.status: creating test/include/test/jemalloc_test.h
config.status: creating config.stamp
config.status: creating bin/jemalloc-config
config.status: creating bin/jemalloc.sh
config.status: creating bin/jeprof
config.status: creating include/jemalloc/jemalloc_defs.h
config.status: creating include/jemalloc/internal/jemalloc_internal_defs.h
config.status: creating test/include/test/jemalloc_test_defs.h
config.status: executing include/jemalloc/internal/private_namespace.h commands
config.status: executing include/jemalloc/internal/private_unnamespace.h commands
config.status: executing include/jemalloc/internal/public_symbols.txt commands
config.status: executing include/jemalloc/internal/public_namespace.h commands
config.status: executing include/jemalloc/internal/public_unnamespace.h commands
config.status: executing include/jemalloc/internal/size_classes.h commands
config.status: executing include/jemalloc/jemalloc_protos_jet.h commands
config.status: executing include/jemalloc/jemalloc_rename.h commands
config.status: executing include/jemalloc/jemalloc_mangle.h commands
config.status: executing include/jemalloc/jemalloc_mangle_jet.h commands
config.status: executing include/jemalloc/jemalloc.h commands
===============================================================================
jemalloc version   : 0.0.0-0-g0000000000000000000000000000000000000000
library revision   : 2

CONFIG             : --enable-prof CC=gcc CFLAGS=-g1 LDFLAGS=
CC                 : gcc
CONFIGURE_CFLAGS   : -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops
SPECIFIED_CFLAGS   : -g1
EXTRA_CFLAGS       :
CPPFLAGS           : -D_GNU_SOURCE -D_REENTRANT
LDFLAGS            :
EXTRA_LDFLAGS      :
LIBS               : -lm  -lgcc -lm -lpthread
RPATH_EXTRA        :

XSLTPROC           : false
XSLROOT            :

PREFIX             : /usr/local
BINDIR             : /usr/local/bin
DATADIR            : /usr/local/share
INCLUDEDIR         : /usr/local/include
LIBDIR             : /usr/local/lib
MANDIR             : /usr/local/share/man

srcroot            : /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/
abs_srcroot        : /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/
objroot            :
abs_objroot        : /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/jemalloc/

JEMALLOC_PREFIX    :
JEMALLOC_PRIVATE_NAMESPACE
                   : je_
install_suffix     :
malloc_conf        :
autogen            : 0
cc-silence         : 1
debug              : 0
code-coverage      : 0
stats              : 1
prof               : 1
prof-libunwind     : 0
prof-libgcc        : 1
prof-gcc           : 0
tcache             : 1
thp                : 1
fill               : 1
utrace             : 0
valgrind           : 0
xmalloc            : 0
munmap             : 0
lazy_lock          : 0
tls                : 1
cache-oblivious    : 1
===============================================================================
gitdir=$(git rev-parse --git-dir 2>/dev/null || true); \
if test -n "$gitdir"; then \
   git submodule update --init --recursive; \
fi
mkdir -p bin
touch bin/.submodules-initialized
go install -v ./pkg/cmd/prereqs
golang.org/x/mod/semver
golang.org/x/xerrors/internal
golang.org/x/sys/execabs
golang.org/x/tools/internal/event/label
golang.org/x/xerrors
golang.org/x/tools/internal/typesinternal
golang.org/x/tools/go/internal/gcimporter
golang.org/x/tools/internal/event/keys
golang.org/x/tools/internal/event/core
golang.org/x/tools/internal/event
golang.org/x/tools/internal/gocommand
golang.org/x/tools/go/internal/packagesdriver
golang.org/x/tools/internal/packagesinternal
golang.org/x/tools/go/gcexportdata
golang.org/x/tools/go/packages
github.com/cockroachdb/cockroach/pkg/cmd/prereqs
go install -v uptodate
GOFLAGS= bin/prereqs ./pkg/cmd/uptodate > bin/uptodate.d.tmp
mv -f bin/uptodate.d.tmp bin/uptodate.d
GOBIN='/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/bin' GOFLAGS= go install -ldflags '-X github.com/cockroachdb/cockroach/pkg/build.typ=development -extldflags "" -X "github.com/cockroachdb/cockroach/pkg/build.tag=v21.2.4" -X "github.com/cockroachdb/cockroach/pkg/build.rev=0c8df44947208da2f6234d2736e8ab6d3b0937c0" -X "github.com/cockroachdb/cockroach/pkg/build.cgoTargetTriple=x86_64-unknown-linux-gnu" -X "github.com/cockroachdb/cockroach/pkg/build.channel=source-archive"  -X "github.com/cockroachdb/cockroach/pkg/build.utcTime=2022/01/15 23:05:21"' -v ./pkg/cmd/uptodate
github.com/cockroachdb/errors/stdstrings
github.com/gogo/protobuf/sortkeys
github.com/kr/text
github.com/cockroachdb/redact/internal/rfmt/fmtsort
github.com/MichaelTJones/walk
github.com/cockroachdb/redact/interfaces
github.com/cockroachdb/redact/internal/fmtforward
github.com/pkg/errors
github.com/gogo/protobuf/proto
github.com/kr/pretty
github.com/cockroachdb/logtags
github.com/cockroachdb/redact/internal/markers
github.com/cockroachdb/redact/internal/redact
github.com/spf13/pflag
github.com/cockroachdb/sentry-go
github.com/cockroachdb/redact/internal/escape
github.com/cockroachdb/redact/internal/buffer
github.com/cockroachdb/redact/internal/rfmt
github.com/cockroachdb/redact/builder
github.com/cockroachdb/redact
github.com/gogo/protobuf/protoc-gen-gogo/descriptor
github.com/gogo/protobuf/types
github.com/gogo/protobuf/gogoproto
github.com/cockroachdb/errors/errorspb
github.com/cockroachdb/errors/errbase
github.com/cockroachdb/errors/markers
github.com/cockroachdb/errors/barriers
github.com/cockroachdb/errors/contexttags
github.com/cockroachdb/errors/secondary
github.com/cockroachdb/errors/withstack
github.com/cockroachdb/errors/hintdetail
github.com/cockroachdb/errors/safedetails
github.com/cockroachdb/errors/telemetrykeys
github.com/cockroachdb/errors/domains
github.com/cockroachdb/errors/assert
github.com/cockroachdb/errors/issuelink
github.com/cockroachdb/errors/report
github.com/cockroachdb/errors/errutil
github.com/cockroachdb/errors
github.com/cockroachdb/errors/oserror
github.com/cockroachdb/cockroach/pkg/cmd/uptodate
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/jemalloc.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2092:7: warning: '__libc_malloc' specifies less restrictive attributes than its target 'malloc': 'alloc_size', 'leaf', 'malloc', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2092 | void *__libc_malloc(size_t size) PREALIAS(je_malloc);
      |       ^~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:539:14: note: '__libc_malloc' target declared here
  539 | extern void *malloc (size_t __size) __THROW __attribute_malloc__
      |              ^~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2098:5: warning: '__posix_memalign' specifies less restrictive attributes than its target 'posix_memalign': 'leaf', 'nonnull', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2098 | int __posix_memalign(void** r, size_t a, size_t s)
      |     ^~~~~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:580:12: note: '__posix_memalign' target declared here
  580 | extern int posix_memalign (void **__memptr, size_t __alignment, size_t __size)
      |            ^~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2097:7: warning: '__libc_valloc' specifies less restrictive attributes than its target 'valloc': 'alloc_size', 'leaf', 'malloc', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2097 | void *__libc_valloc(size_t size) PREALIAS(je_valloc);
      |       ^~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:574:14: note: '__libc_valloc' target declared here
  574 | extern void *valloc (size_t __size) __THROW __attribute_malloc__
      |              ^~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2096:7: warning: '__libc_memalign' specifies less restrictive attributes than its target 'memalign': 'malloc', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2096 | void *__libc_memalign(size_t align, size_t s) PREALIAS(je_memalign);
      |       ^~~~~~~~~~~~~~~
In file included from include/jemalloc/internal/jemalloc_internal.h:20,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
include/jemalloc/internal/../jemalloc.h:79:23: note: '__libc_memalign' target declared here
   79 | #  define je_memalign memalign
      |                       ^~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2035:1: note: in expansion of macro 'je_memalign'
 2035 | je_memalign(size_t alignment, size_t size)
      | ^~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2095:7: warning: '__libc_calloc' specifies less restrictive attributes than its target 'calloc': 'alloc_size', 'leaf', 'malloc', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2095 | void *__libc_calloc(size_t n, size_t size) PREALIAS(je_calloc);
      |       ^~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:542:14: note: '__libc_calloc' target declared here
  542 | extern void *calloc (size_t __nmemb, size_t __size)
      |              ^~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2094:7: warning: '__libc_realloc' specifies less restrictive attributes than its target 'realloc': 'alloc_size', 'leaf', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2094 | void *__libc_realloc(void* ptr, size_t size) PREALIAS(je_realloc);
      |       ^~~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:550:14: note: '__libc_realloc' target declared here
  550 | extern void *realloc (void *__ptr, size_t __size)
      |              ^~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2093:6: warning: '__libc_free' specifies less restrictive attributes than its target 'free': 'leaf', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2093 | void __libc_free(void* ptr) PREALIAS(je_free);
      |      ^~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:565:13: note: '__libc_free' target declared here
  565 | extern void free (void *__ptr) __THROW;
      |             ^~~~
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/arena.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/arena.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/atomic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/atomic.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/base.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/base.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/bitmap.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/bitmap.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/chunk.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/chunk.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/chunk_dss.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/chunk_dss.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/chunk_mmap.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/chunk_mmap.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/ckh.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/ckh.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/ctl.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/ctl.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/extent.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/extent.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/hash.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/hash.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/huge.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/huge.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/mb.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/mb.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/mutex.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/mutex.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/nstime.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/nstime.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/pages.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/pages.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/prng.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/prng.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/prof.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/prof.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/quarantine.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/quarantine.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/rtree.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/rtree.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/stats.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/stats.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/spin.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/spin.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/tcache.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/tcache.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/ticker.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/ticker.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/tsd.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/tsd.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/util.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c: In function 'je_malloc_vsnprintf':
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:359:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  359 |  case '?' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:377:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  377 |  case 'j' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:365:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  365 |  case 'l' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:371:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  371 |  case 'q' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:386:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  386 |  case 'z' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/witness.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/witness.c
ar crus lib/libjemalloc.a src/jemalloc.o src/arena.o src/atomic.o src/base.o src/bitmap.o src/chunk.o src/chunk_dss.o src/chunk_mmap.o src/ckh.o src/ctl.o src/extent.o src/hash.o src/huge.o src/mb.o src/mutex.o src/nstime.o src/pages.o src/prng.o src/prof.o src/quarantine.o src/rtree.o src/stats.o src/spin.o src/tcache.o src/ticker.o src/tsd.o src/util.o src/witness.o
ar: `u' modifier ignored since `D' is the default (see `U')
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/jemalloc.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2092:7: warning: '__libc_malloc' specifies less restrictive attributes than its target 'malloc': 'alloc_size', 'leaf', 'malloc', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2092 | void *__libc_malloc(size_t size) PREALIAS(je_malloc);
      |       ^~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:539:14: note: '__libc_malloc' target declared here
  539 | extern void *malloc (size_t __size) __THROW __attribute_malloc__
      |              ^~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2098:5: warning: '__posix_memalign' specifies less restrictive attributes than its target 'posix_memalign': 'leaf', 'nonnull', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2098 | int __posix_memalign(void** r, size_t a, size_t s)
      |     ^~~~~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:580:12: note: '__posix_memalign' target declared here
  580 | extern int posix_memalign (void **__memptr, size_t __alignment, size_t __size)
      |            ^~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2097:7: warning: '__libc_valloc' specifies less restrictive attributes than its target 'valloc': 'alloc_size', 'leaf', 'malloc', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2097 | void *__libc_valloc(size_t size) PREALIAS(je_valloc);
      |       ^~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:574:14: note: '__libc_valloc' target declared here
  574 | extern void *valloc (size_t __size) __THROW __attribute_malloc__
      |              ^~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2096:7: warning: '__libc_memalign' specifies less restrictive attributes than its target 'memalign': 'malloc', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2096 | void *__libc_memalign(size_t align, size_t s) PREALIAS(je_memalign);
      |       ^~~~~~~~~~~~~~~
In file included from include/jemalloc/internal/jemalloc_internal.h:20,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
include/jemalloc/internal/../jemalloc.h:79:23: note: '__libc_memalign' target declared here
   79 | #  define je_memalign memalign
      |                       ^~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2035:1: note: in expansion of macro 'je_memalign'
 2035 | je_memalign(size_t alignment, size_t size)
      | ^~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2095:7: warning: '__libc_calloc' specifies less restrictive attributes than its target 'calloc': 'alloc_size', 'leaf', 'malloc', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2095 | void *__libc_calloc(size_t n, size_t size) PREALIAS(je_calloc);
      |       ^~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:542:14: note: '__libc_calloc' target declared here
  542 | extern void *calloc (size_t __nmemb, size_t __size)
      |              ^~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2094:7: warning: '__libc_realloc' specifies less restrictive attributes than its target 'realloc': 'alloc_size', 'leaf', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2094 | void *__libc_realloc(void* ptr, size_t size) PREALIAS(je_realloc);
      |       ^~~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:550:14: note: '__libc_realloc' target declared here
  550 | extern void *realloc (void *__ptr, size_t __size)
      |              ^~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2093:6: warning: '__libc_free' specifies less restrictive attributes than its target 'free': 'leaf', 'nothrow' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wmissing-attributes-Wmissing-attributes8;;]
 2093 | void __libc_free(void* ptr) PREALIAS(je_free);
      |      ^~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include/jemalloc/internal/jemalloc_internal_decls.h:42,
                 from include/jemalloc/internal/jemalloc_internal.h:5,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/jemalloc.c:2:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/stdlib.h:565:13: note: '__libc_free' target declared here
  565 | extern void free (void *__ptr) __THROW;
      |             ^~~~
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/arena.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/arena.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/atomic.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/atomic.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/base.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/base.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/bitmap.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/bitmap.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/chunk.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/chunk.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/chunk_dss.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/chunk_dss.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/chunk_mmap.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/chunk_mmap.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/ckh.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/ckh.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/ctl.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/ctl.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/extent.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/extent.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/hash.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/hash.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/huge.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/huge.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/mb.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/mb.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/mutex.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/mutex.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/nstime.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/nstime.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/pages.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/pages.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/prng.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/prng.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/prof.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/prof.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/quarantine.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/quarantine.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/rtree.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/rtree.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/stats.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/stats.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/spin.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/spin.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/tcache.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/tcache.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/ticker.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/ticker.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/tsd.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/tsd.c
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/util.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c: In function 'je_malloc_vsnprintf':
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:359:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  359 |  case '?' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:377:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  377 |  case 'j' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:365:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  365 |  case 'l' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:371:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  371 |  case 'q' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:386:2: warning: case label value exceeds maximum value for type [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wswitch-outside-range-Wswitch-outside-range8;;]
  386 |  case 'z' | 0x80:      \
      |  ^~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/util.c:569:5: note: in expansion of macro 'GET_ARG_NUMERIC'
  569 |     GET_ARG_NUMERIC(val, 'p');
      |     ^~~~~~~~~~~~~~~
gcc -std=gnu11 -Wall -Werror=declaration-after-statement -Wsign-compare -pipe -g3 -fvisibility=hidden -O3 -funroll-loops -g1 -fPIC -DPIC -c -D_GNU_SOURCE -D_REENTRANT -I/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/include -Iinclude -o src/witness.pic.o /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/jemalloc/src/witness.c
ar crus lib/libjemalloc_pic.a src/jemalloc.pic.o src/arena.pic.o src/atomic.pic.o src/base.pic.o src/bitmap.pic.o src/chunk.pic.o src/chunk_dss.pic.o src/chunk_mmap.pic.o src/ckh.pic.o src/ctl.pic.o src/extent.pic.o src/hash.pic.o src/huge.pic.o src/mb.pic.o src/mutex.pic.o src/nstime.pic.o src/pages.pic.o src/prng.pic.o src/prof.pic.o src/quarantine.pic.o src/rtree.pic.o src/stats.pic.o src/spin.pic.o src/tcache.pic.o src/ticker.pic.o src/tsd.pic.o src/util.pic.o src/witness.pic.o
ar: `u' modifier ignored since `D' is the default (see `U')
cd /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit && autoconf
aclocal.m4:17: warning: this file was generated for autoconf 2.69.
You have another version of autoconf.  It may work, but is not guaranteed to.
If you have problems, you may need to regenerate the build system entirely.
To do so, use the procedure documented by the package, typically 'autoreconf'.
configure.ac:29: warning: The macro `AC_CONFIG_HEADER' is obsolete.
configure.ac:29: You should run autoupdate.
./lib/autoconf/status.m4:719: AC_CONFIG_HEADER is expanded from...
configure.ac:29: the top level
configure.ac:35: warning: The macro `AC_PROG_LIBTOOL' is obsolete.
configure.ac:35: You should run autoupdate.
m4/libtool.m4:99: AC_PROG_LIBTOOL is expanded from...
configure.ac:35: the top level
configure.ac:46: warning: The macro `AC_PROG_CC_C99' is obsolete.
configure.ac:46: You should run autoupdate.
./lib/autoconf/c.m4:1659: AC_PROG_CC_C99 is expanded from...
configure.ac:46: the top level
configure.ac:74: warning: The macro `AC_HEADER_STDC' is obsolete.
configure.ac:74: You should run autoupdate.
./lib/autoconf/headers.m4:704: AC_HEADER_STDC is expanded from...
configure.ac:74: the top level
configure.ac:121: warning: The macro `AC_TYPE_SIGNAL' is obsolete.
configure.ac:121: You should run autoupdate.
./lib/autoconf/types.m4:776: AC_TYPE_SIGNAL is expanded from...
configure.ac:121: the top level
configure.ac:142: warning: The macro `AC_TRY_LINK' is obsolete.
configure.ac:142: You should run autoupdate.
./lib/autoconf/general.m4:2920: AC_TRY_LINK is expanded from...
acinclude.m4:36: EL_GETPW_R_POSIX is expanded from...
configure.ac:142: the top level
configure.ac:143: warning: The macro `AC_TRY_LINK' is obsolete.
configure.ac:143: You should run autoupdate.
./lib/autoconf/general.m4:2920: AC_TRY_LINK is expanded from...
acinclude.m4:52: EL_GETPW_R_DRAFT is expanded from...
configure.ac:143: the top level
rm -rf /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/libedit
mkdir -p /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/libedit
cd /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/libedit && /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/configure   --disable-examples --disable-shared
checking for gcc... gcc
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... no
checking for suffix of object files... o
checking whether the compiler supports GNU C... yes
checking whether gcc accepts -g... yes
checking for gcc option to enable C11 features... none needed
checking whether gcc understands -c and -o together... yes
checking for stdio.h... yes
checking for stdlib.h... yes
checking for string.h... yes
checking for inttypes.h... yes
checking for stdint.h... yes
checking for strings.h... yes
checking for sys/stat.h... yes
checking for sys/types.h... yes
checking for unistd.h... yes
checking for wchar.h... yes
checking for minix/config.h... no
checking for vfork.h... no
checking whether it is safe to define __EXTENSIONS__... yes
checking whether _XOPEN_SOURCE should be defined... no
checking for a BSD-compatible install... /nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin/install -c
checking whether build environment is sane... yes
checking for a race-free mkdir -p... /nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin/mkdir -p
checking for gawk... gawk
checking whether make sets $(MAKE)... yes
checking whether make supports the include directive... yes (GNU style)
checking whether make supports nested variables... yes
checking dependency style of gcc... gcc3
checking build system type... x86_64-pc-linux-gnu
checking host system type... x86_64-pc-linux-gnu
checking how to print strings... printf
checking for a sed that does not truncate output... /nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/bin/sed
checking for grep that handles long lines and -e... /nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin/grep
checking for egrep... /nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin/grep -E
checking for fgrep... /nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin/grep -F
checking for ld used by gcc... ld
checking if the linker (ld) is GNU ld... yes
checking for BSD- or MS-compatible name lister (nm)... nm
checking the name lister (nm) interface... BSD nm
checking whether ln -s works... yes
checking the maximum length of command line arguments... 1572864
checking how to convert x86_64-pc-linux-gnu file names to x86_64-pc-linux-gnu format... func_convert_file_noop
checking how to convert x86_64-pc-linux-gnu file names to toolchain format... func_convert_file_noop
checking for ld option to reload object files... -r
checking for objdump... objdump
checking how to recognize dependent libraries... pass_all
checking for dlltool... no
checking how to associate runtime and link libraries... printf %s\n
checking for archiver @FILE support... @
checking for strip... strip
checking for ranlib... ranlib
checking command to parse nm output from gcc object... ok
checking for sysroot... no
checking for a working dd... /nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin/dd
checking how to truncate binary pipes... /nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin/dd bs=4096 count=1
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/configure: line 7444: /usr/bin/file: No such file or directory
checking for mt... no
checking if : is a manifest tool... no
checking for dlfcn.h... yes
checking for objdir... .libs
checking if gcc supports -fno-rtti -fno-exceptions... no
checking for gcc option to produce PIC... -fPIC -DPIC
checking if gcc PIC flag -fPIC -DPIC works... yes
checking if gcc static flag -static works... no
checking if gcc supports -c -o file.o... yes
checking if gcc supports -c -o file.o... (cached) yes
checking whether the gcc linker (ld) supports shared libraries... yes
checking dynamic linker characteristics... GNU/Linux ld.so
checking how to hardcode library paths into programs... immediate
checking whether stripping libraries is possible... yes
checking if libtool supports shared libraries... yes
checking whether to build shared libraries... no
checking whether to build static libraries... yes
checking whether make supports nested variables... (cached) yes
checking whether to enable maintainer-specific portions of Makefiles... no
checking whether ln -s works... yes
checking for gawk... (cached) gawk
checking for nroff... no
checking for awf... no
checking for tgetent in -lncurses... yes
checking if you want wide-character code... no
configure: WARNING: --enable-widec is deprecated, wide-character/UTF-8 is always enabled
checking for dirent.h that defines DIR... yes
checking for library containing opendir... none required
checking for egrep... (cached) /nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin/grep -E
checking for sys/wait.h that is POSIX.1 compatible... yes
checking for fcntl.h... yes
checking for limits.h... yes
checking for malloc.h... yes
checking for stdlib.h... (cached) yes
checking for string.h... (cached) yes
checking for sys/ioctl.h... yes
checking for sys/param.h... yes
checking for unistd.h... (cached) yes
checking for curses.h... yes
checking for ncurses.h... yes
checking for sys/cdefs.h... yes
checking for termcap.h... yes
checking for ncurses.h... (cached) yes
checking for termios.h... yes
checking for term.h... yes
checking for struct dirent.d_namlen... no
checking for an ANSI C-conforming const... yes
checking for pid_t... yes
checking for size_t... yes
checking for u_int32_t... yes
checking whether closedir returns void... no
checking for fork... yes
checking for vfork... yes
checking for working fork... yes
checking for working vfork... (cached) yes
checking how to run the C preprocessor... gcc -E
checking whether gcc needs -traditional... no
checking return type of signal handlers... void
checking whether lstat correctly handles trailing slash... yes
checking whether stat accepts an empty string... no
checking for endpwent... yes
checking for isascii... yes
checking for memchr... yes
checking for memset... yes
checking for re_comp... yes
checking for regcomp... yes
checking for strcasecmp... yes
checking for strchr... yes
checking for strcspn... yes
checking for strdup... yes
checking for strerror... yes
checking for strrchr... yes
checking for strstr... yes
checking for strtol... yes
checking for issetugid... no
checking for wcsdup... yes
checking for strlcpy... no
checking for strlcat... no
checking for getline... yes
checking for vis... no
checking for strvis... no
checking for strunvis... no
checking for __secure_getenv... no
checking for secure_getenv... yes
checking for strlcpy... (cached) no
checking for strlcat... (cached) no
checking for vis... (cached) no
checking for unvis... no
checking whether getpwnam_r and getpwuid_r are posix like... yes
checking whether getpwnam_r and getpwuid_r are posix _draft_ like... no
checking that generated files are newer than configure... done
configure: creating ./config.status
config.status: creating Makefile
config.status: creating libedit.pc
config.status: creating src/Makefile
config.status: creating doc/Makefile
config.status: creating examples/Makefile
config.status: creating config.h
config.status: executing depfiles commands
config.status: executing libtool commands
AWK=gawk sh /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/makelist -h /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/vi.c > vi.h
AWK=gawk sh /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/makelist -h /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/emacs.c > emacs.h
AWK=gawk sh /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/makelist -h /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/common.c > common.h
AWK=gawk sh /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/makelist -fh vi.h emacs.h common.h  > fcns.h
AWK=gawk sh /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/makelist -bh /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/vi.c /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/emacs.c /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/common.c > help.h
AWK=gawk sh /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/makelist -fc vi.h emacs.h common.h  > func.h
make  all-am
  CC       chared.lo
  CC       common.lo
  CC       el.lo
  CC       eln.lo
  CC       emacs.lo
  CC       hist.lo
  CC       keymacro.lo
  CC       map.lo
  CC       chartype.lo
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/chartype.c: In function 'ct_encode_char':
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/chartype.c:206:3: warning: ignoring return value of 'wctomb' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
  206 |   wctomb(NULL, L'\0');
      |   ^~~~~~~~~~~~~~~~~~~
  CC       parse.lo
  CC       prompt.lo
  CC       read.lo
  CC       refresh.lo
  CC       search.lo
  CC       sig.lo
  CC       terminal.lo
  CC       tty.lo
  CC       vi.lo
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/vi.c: In function 'vi_histedit':
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/vi.c:1033:2: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
 1033 |  write(fd, cp, len);
      |  ^~~~~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/vi.c:1034:2: warning: ignoring return value of 'write' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
 1034 |  write(fd, "\n", (size_t)1);
      |  ^~~~~~~~~~~~~~~~~~~~~~~~~~
  CC       wcsdup.lo
  CC       tokenizer.lo
  CC       tokenizern.lo
  CC       history.lo
  CC       historyn.lo
In file included from /nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/string.h:519,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/history.c:53,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/historyn.c:3:
In function 'strncat',
    inlined from 'history_def_add' at /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/history.c:431:9:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/bits/string_fortified.h:135:10: warning: '__builtin_strncat' specified bound depends on the length of the source argument [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
  135 |   return __builtin___strncat_chk (__dest, __src, __len,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
  136 |       __glibc_objsize (__dest));
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/historyn.c:3:
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/history.c: In function 'history_def_add':
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/history.c:69:20: note: length computed here
   69 | #define Strlen(s)  strlen(s)
      |                    ^~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/history.c:423:27: note: in expansion of macro 'Strlen'
  423 |  len = Strlen(evp->str) + Strlen(str) + 1;
      |                           ^~~~~~
  CC       filecomplete.lo
  CC       readline.lo
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/readline.c: In function 'history_truncate_file':
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/readline.c:1338:9: warning: ignoring return value of 'ftruncate' declared with attribute 'warn_unused_result' [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wunused-result-Wunused-result8;;]
 1338 |   (void)ftruncate(fileno(fp), off);
      |         ^~~~~~~~~~~~~~~~~~~~~~~~~~
In file included from /nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/string.h:519,
                 from /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/readline.c:49:
In function 'strncpy',
    inlined from '_rl_compat_sub' at /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/readline.c:522:10,
    inlined from '_history_expand_command' at /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/readline.c:900:11,
    inlined from 'history_expand' at /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/readline.c:1018:9:
/nix/store/d47cb7x8g1f4zsn5qa95n7zvmzr467dg-glibc-2.33-59-dev/include/bits/string_fortified.h:95:10: warning: '__builtin_strncpy' specified bound depends on the length of the source argument [8;;https://gcc.gnu.org/onlinedocs/gcc/Warning-Options.html#index-Wstringop-overflow=-Wstringop-overflow=8;;]
   95 |   return __builtin___strncpy_chk (__dest, __src, __len,
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   96 |       __glibc_objsize (__dest));
      |       ~~~~~~~~~~~~~~~~~~~~~~~~~
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/readline.c: In function 'history_expand':
/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/libedit/src/readline.c:502:13: note: length computed here
  502 |  with_len = strlen(with);
      |             ^~~~~~~~~~~~
  CC       literal.lo
  CC       strlcpy.lo
  CC       strlcat.lo
  CC       vis.lo
  CC       unvis.lo
  CCLD     libedit.la
ar: `u' modifier ignored since `D' is the default (see `U')
rm -rf /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/proj
mkdir -p /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/proj
cd /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/proj && cmake  -DCMAKE_TARGET_MESSAGES=OFF   /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/proj -DCMAKE_BUILD_TYPE=Release -DBUILD_LIBPROJ_SHARED=OFF
CMake Deprecation Warning at CMakeLists.txt:12 (cmake_minimum_required):
  Compatibility with CMake < 2.8.12 will be removed from a future version of
  CMake.

  Update the VERSION argument <min> value or use a ...<max> suffix to tell
  CMake that the project does not need compatibility with older versions.

-- The C compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
--
-- Configuring PROJ:
--
-- PROJ_VERSION                             = 4.9.3
-- Looking for include file dlfcn.h
-- Looking for include file dlfcn.h - found
-- Looking for include file inttypes.h
-- Looking for include file inttypes.h - found
-- Looking for include file jni.h
-- Looking for include file jni.h - not found
-- Looking for include file memory.h
-- Looking for include file memory.h - found
-- Looking for include file stdint.h
-- Looking for include file stdint.h - found
-- Looking for include file stdlib.h
-- Looking for include file stdlib.h - found
-- Looking for include file string.h
-- Looking for include file string.h - found
-- Looking for include file sys/stat.h
-- Looking for include file sys/stat.h - found
-- Looking for include file sys/types.h
-- Looking for include file sys/types.h - found
-- Looking for include file unistd.h
-- Looking for include file unistd.h - found
-- Looking for 4 include files stdlib.h, ..., float.h
-- Looking for 4 include files stdlib.h, ..., float.h - found
-- Looking for localeconv
-- Looking for localeconv - found
-- Looking for ceil in m
-- Looking for ceil in m - found
CMake Deprecation Warning at cmake/policies.cmake:2 (cmake_policy):
  The OLD behavior for policy CMP0022 will be removed from a future version
  of CMake.

  The cmake-policies(7) manual explains that the OLD behaviors of all
  policies are deprecated and that a policy should be set to OLD only under
  specific short-term circumstances.  Projects should be ported to the NEW
  behavior and not rely on setting a policy to OLD.
Call Stack (most recent call first):
  CMakeLists.txt:44 (include)

-- Looking for pthread.h
-- Looking for pthread.h - found
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD
-- Performing Test CMAKE_HAVE_LIBC_PTHREAD - Failed
-- Looking for pthread_create in pthreads
-- Looking for pthread_create in pthreads - not found
-- Looking for pthread_create in pthread
-- Looking for pthread_create in pthread - found
-- Found Threads: TRUE
-- Performing Test HAVE_PTHREAD_MUTEX_RECURSIVE
-- Performing Test HAVE_PTHREAD_MUTEX_RECURSIVE - Success
-- PROJ_PLATFORM_NAME                       = x64
-- PROJ_COMPILER_NAME                       = gcc-10.3.0
-- PROJ4_TESTS                              = ON
--
-- Configuring proj library:
--
-- JNI_SUPPORT                              = OFF
-- PROJ_CORE_TARGET                         = proj
-- PROJ_CORE_TARGET_OUTPUT_NAME             = proj
-- PROJ_LIBRARY_TYPE                        = STATIC
-- PROJ_LIBRARIES                           = proj
-- Configuring done
-- Generating done
-- Build files have been written to: /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/proj
[  1%] Building C object src/CMakeFiles/proj.dir/nad_init.c.o
[  1%] Building C object src/CMakeFiles/proj.dir/PJ_aea.c.o
[  2%] Building C object src/CMakeFiles/proj.dir/PJ_aeqd.c.o
[  2%] Building C object src/CMakeFiles/proj.dir/PJ_airy.c.o
[  3%] Building C object src/CMakeFiles/proj.dir/PJ_aitoff.c.o
[  4%] Building C object src/CMakeFiles/proj.dir/PJ_august.c.o
[  4%] Building C object src/CMakeFiles/proj.dir/PJ_bacon.c.o
[  5%] Building C object src/CMakeFiles/proj.dir/PJ_bipc.c.o
[  5%] Building C object src/CMakeFiles/proj.dir/PJ_boggs.c.o
[  6%] Building C object src/CMakeFiles/proj.dir/PJ_bonne.c.o
[  6%] Building C object src/CMakeFiles/proj.dir/PJ_calcofi.c.o
[  7%] Building C object src/CMakeFiles/proj.dir/PJ_cass.c.o
[  7%] Building C object src/CMakeFiles/proj.dir/PJ_cc.c.o
[  8%] Building C object src/CMakeFiles/proj.dir/PJ_cea.c.o
[  9%] Building C object src/CMakeFiles/proj.dir/PJ_chamb.c.o
[  9%] Building C object src/CMakeFiles/proj.dir/PJ_collg.c.o
[ 10%] Building C object src/CMakeFiles/proj.dir/PJ_comill.c.o
[ 10%] Building C object src/CMakeFiles/proj.dir/PJ_crast.c.o
[ 11%] Building C object src/CMakeFiles/proj.dir/PJ_denoy.c.o
[ 11%] Building C object src/CMakeFiles/proj.dir/PJ_eck1.c.o
[ 13%] Building C object src/CMakeFiles/proj.dir/PJ_eck2.c.o
[ 13%] Building C object src/CMakeFiles/proj.dir/PJ_eck3.c.o
[ 14%] Building C object src/CMakeFiles/proj.dir/PJ_eck4.c.o
[ 14%] Building C object src/CMakeFiles/proj.dir/PJ_eck5.c.o
[ 15%] Building C object src/CMakeFiles/proj.dir/PJ_eqc.c.o
[ 16%] Building C object src/CMakeFiles/proj.dir/PJ_eqdc.c.o
[ 16%] Building C object src/CMakeFiles/proj.dir/PJ_fahey.c.o
[ 17%] Building C object src/CMakeFiles/proj.dir/PJ_fouc_s.c.o
[ 17%] Building C object src/CMakeFiles/proj.dir/PJ_gall.c.o
[ 18%] Building C object src/CMakeFiles/proj.dir/PJ_geos.c.o
[ 18%] Building C object src/CMakeFiles/proj.dir/PJ_gins8.c.o
[ 19%] Building C object src/CMakeFiles/proj.dir/PJ_gnom.c.o
[ 19%] Building C object src/CMakeFiles/proj.dir/PJ_gn_sinu.c.o
[ 20%] Building C object src/CMakeFiles/proj.dir/PJ_goode.c.o
[ 21%] Building C object src/CMakeFiles/proj.dir/PJ_gstmerc.c.o
[ 21%] Building C object src/CMakeFiles/proj.dir/PJ_hammer.c.o
[ 22%] Building C object src/CMakeFiles/proj.dir/PJ_hatano.c.o
[ 22%] Building C object src/CMakeFiles/proj.dir/PJ_igh.c.o
[ 23%] Building C object src/CMakeFiles/proj.dir/PJ_isea.c.o
[ 23%] Building C object src/CMakeFiles/proj.dir/PJ_imw_p.c.o
[ 25%] Building C object src/CMakeFiles/proj.dir/PJ_krovak.c.o
[ 25%] Building C object src/CMakeFiles/proj.dir/PJ_labrd.c.o
[ 26%] Building C object src/CMakeFiles/proj.dir/PJ_laea.c.o
[ 26%] Building C object src/CMakeFiles/proj.dir/PJ_lagrng.c.o
[ 27%] Building C object src/CMakeFiles/proj.dir/PJ_larr.c.o
[ 28%] Building C object src/CMakeFiles/proj.dir/PJ_lask.c.o
[ 28%] Building C object src/CMakeFiles/proj.dir/PJ_lcca.c.o
[ 29%] Building C object src/CMakeFiles/proj.dir/PJ_lcc.c.o
[ 29%] Building C object src/CMakeFiles/proj.dir/PJ_loxim.c.o
[ 30%] Building C object src/CMakeFiles/proj.dir/PJ_lsat.c.o
[ 30%] Building C object src/CMakeFiles/proj.dir/PJ_misrsom.c.o
[ 31%] Building C object src/CMakeFiles/proj.dir/PJ_mbt_fps.c.o
[ 31%] Building C object src/CMakeFiles/proj.dir/PJ_mbtfpp.c.o
[ 32%] Building C object src/CMakeFiles/proj.dir/PJ_mbtfpq.c.o
[ 33%] Building C object src/CMakeFiles/proj.dir/PJ_merc.c.o
[ 33%] Building C object src/CMakeFiles/proj.dir/PJ_mill.c.o
[ 34%] Building C object src/CMakeFiles/proj.dir/PJ_mod_ster.c.o
[ 34%] Building C object src/CMakeFiles/proj.dir/PJ_moll.c.o
[ 35%] Building C object src/CMakeFiles/proj.dir/PJ_natearth.c.o
[ 35%] Building C object src/CMakeFiles/proj.dir/PJ_natearth2.c.o
[ 36%] Building C object src/CMakeFiles/proj.dir/PJ_nell.c.o
[ 36%] Building C object src/CMakeFiles/proj.dir/PJ_nell_h.c.o
[ 38%] Building C object src/CMakeFiles/proj.dir/PJ_nocol.c.o
[ 38%] Building C object src/CMakeFiles/proj.dir/PJ_nsper.c.o
[ 39%] Building C object src/CMakeFiles/proj.dir/PJ_nzmg.c.o
[ 40%] Building C object src/CMakeFiles/proj.dir/PJ_ob_tran.c.o
[ 40%] Building C object src/CMakeFiles/proj.dir/PJ_ocea.c.o
[ 41%] Building C object src/CMakeFiles/proj.dir/PJ_oea.c.o
[ 41%] Building C object src/CMakeFiles/proj.dir/PJ_omerc.c.o
[ 42%] Building C object src/CMakeFiles/proj.dir/PJ_ortho.c.o
[ 42%] Building C object src/CMakeFiles/proj.dir/PJ_patterson.c.o
[ 43%] Building C object src/CMakeFiles/proj.dir/PJ_poly.c.o
[ 43%] Building C object src/CMakeFiles/proj.dir/PJ_putp2.c.o
[ 44%] Building C object src/CMakeFiles/proj.dir/PJ_putp3.c.o
[ 45%] Building C object src/CMakeFiles/proj.dir/PJ_putp4p.c.o
[ 45%] Building C object src/CMakeFiles/proj.dir/PJ_putp5.c.o
[ 46%] Building C object src/CMakeFiles/proj.dir/PJ_putp6.c.o
[ 46%] Building C object src/CMakeFiles/proj.dir/PJ_qsc.c.o
[ 47%] Building C object src/CMakeFiles/proj.dir/PJ_robin.c.o
[ 47%] Building C object src/CMakeFiles/proj.dir/PJ_rpoly.c.o
[ 48%] Building C object src/CMakeFiles/proj.dir/PJ_sch.c.o
[ 48%] Building C object src/CMakeFiles/proj.dir/PJ_sconics.c.o
[ 50%] Building C object src/CMakeFiles/proj.dir/PJ_somerc.c.o
[ 50%] Building C object src/CMakeFiles/proj.dir/PJ_sterea.c.o
[ 51%] Building C object src/CMakeFiles/proj.dir/PJ_stere.c.o
[ 52%] Building C object src/CMakeFiles/proj.dir/PJ_sts.c.o
[ 52%] Building C object src/CMakeFiles/proj.dir/PJ_tcc.c.o
[ 53%] Building C object src/CMakeFiles/proj.dir/PJ_tcea.c.o
[ 53%] Building C object src/CMakeFiles/proj.dir/PJ_times.c.o
[ 54%] Building C object src/CMakeFiles/proj.dir/PJ_tmerc.c.o
[ 54%] Building C object src/CMakeFiles/proj.dir/PJ_tpeqd.c.o
[ 55%] Building C object src/CMakeFiles/proj.dir/PJ_urm5.c.o
[ 55%] Building C object src/CMakeFiles/proj.dir/PJ_urmfps.c.o
[ 56%] Building C object src/CMakeFiles/proj.dir/PJ_vandg.c.o
[ 56%] Building C object src/CMakeFiles/proj.dir/PJ_vandg2.c.o
[ 57%] Building C object src/CMakeFiles/proj.dir/PJ_vandg4.c.o
[ 58%] Building C object src/CMakeFiles/proj.dir/PJ_wag2.c.o
[ 58%] Building C object src/CMakeFiles/proj.dir/PJ_wag3.c.o
[ 59%] Building C object src/CMakeFiles/proj.dir/PJ_wag7.c.o
[ 59%] Building C object src/CMakeFiles/proj.dir/PJ_wink1.c.o
[ 60%] Building C object src/CMakeFiles/proj.dir/PJ_wink2.c.o
[ 60%] Building C object src/CMakeFiles/proj.dir/proj_etmerc.c.o
[ 61%] Building C object src/CMakeFiles/proj.dir/aasincos.c.o
[ 61%] Building C object src/CMakeFiles/proj.dir/adjlon.c.o
[ 63%] Building C object src/CMakeFiles/proj.dir/bch2bps.c.o
[ 64%] Building C object src/CMakeFiles/proj.dir/bchgen.c.o
[ 64%] Building C object src/CMakeFiles/proj.dir/biveval.c.o
[ 65%] Building C object src/CMakeFiles/proj.dir/dmstor.c.o
[ 65%] Building C object src/CMakeFiles/proj.dir/emess.c.o
[ 66%] Building C object src/CMakeFiles/proj.dir/geocent.c.o
[ 66%] Building C object src/CMakeFiles/proj.dir/geodesic.c.o
[ 67%] Building C object src/CMakeFiles/proj.dir/mk_cheby.c.o
[ 67%] Building C object src/CMakeFiles/proj.dir/nad_cvt.c.o
[ 68%] Building C object src/CMakeFiles/proj.dir/nad_intr.c.o
[ 68%] Building C object src/CMakeFiles/proj.dir/pj_apply_gridshift.c.o
[ 69%] Building C object src/CMakeFiles/proj.dir/pj_apply_vgridshift.c.o
[ 70%] Building C object src/CMakeFiles/proj.dir/pj_auth.c.o
[ 70%] Building C object src/CMakeFiles/proj.dir/pj_ctx.c.o
[ 71%] Building C object src/CMakeFiles/proj.dir/pj_fileapi.c.o
[ 71%] Building C object src/CMakeFiles/proj.dir/pj_datum_set.c.o
[ 72%] Building C object src/CMakeFiles/proj.dir/pj_datums.c.o
[ 72%] Building C object src/CMakeFiles/proj.dir/pj_deriv.c.o
[ 73%] Building C object src/CMakeFiles/proj.dir/pj_ell_set.c.o
[ 73%] Building C object src/CMakeFiles/proj.dir/pj_ellps.c.o
[ 75%] Building C object src/CMakeFiles/proj.dir/pj_errno.c.o
[ 76%] Building C object src/CMakeFiles/proj.dir/pj_factors.c.o
[ 76%] Building C object src/CMakeFiles/proj.dir/pj_fwd.c.o
[ 77%] Building C object src/CMakeFiles/proj.dir/pj_fwd3d.c.o
[ 77%] Building C object src/CMakeFiles/proj.dir/pj_gauss.c.o
[ 78%] Building C object src/CMakeFiles/proj.dir/pj_gc_reader.c.o
[ 78%] Building C object src/CMakeFiles/proj.dir/pj_generic_selftest.c.o
[ 79%] Building C object src/CMakeFiles/proj.dir/pj_geocent.c.o
[ 79%] Building C object src/CMakeFiles/proj.dir/pj_gridcatalog.c.o
[ 80%] Building C object src/CMakeFiles/proj.dir/pj_gridinfo.c.o
[ 80%] Building C object src/CMakeFiles/proj.dir/pj_gridlist.c.o
[ 81%] Building C object src/CMakeFiles/proj.dir/PJ_healpix.c.o
[ 82%] Building C object src/CMakeFiles/proj.dir/pj_init.c.o
[ 82%] Building C object src/CMakeFiles/proj.dir/pj_initcache.c.o
[ 83%] Building C object src/CMakeFiles/proj.dir/pj_inv.c.o
[ 83%] Building C object src/CMakeFiles/proj.dir/pj_inv3d.c.o
[ 84%] Building C object src/CMakeFiles/proj.dir/pj_latlong.c.o
[ 84%] Building C object src/CMakeFiles/proj.dir/pj_list.c.o
[ 85%] Building C object src/CMakeFiles/proj.dir/pj_log.c.o
[ 85%] Building C object src/CMakeFiles/proj.dir/pj_malloc.c.o
[ 86%] Building C object src/CMakeFiles/proj.dir/pj_mlfn.c.o
[ 88%] Building C object src/CMakeFiles/proj.dir/pj_msfn.c.o
[ 88%] Building C object src/CMakeFiles/proj.dir/pj_mutex.c.o
[ 89%] Building C object src/CMakeFiles/proj.dir/pj_open_lib.c.o
[ 89%] Building C object src/CMakeFiles/proj.dir/pj_param.c.o
[ 90%] Building C object src/CMakeFiles/proj.dir/pj_phi2.c.o
[ 90%] Building C object src/CMakeFiles/proj.dir/pj_pr_list.c.o
[ 91%] Building C object src/CMakeFiles/proj.dir/pj_qsfn.c.o
[ 91%] Building C object src/CMakeFiles/proj.dir/pj_release.c.o
[ 92%] Building C object src/CMakeFiles/proj.dir/pj_run_selftests.c.o
[ 92%] Building C object src/CMakeFiles/proj.dir/pj_strerrno.c.o
[ 93%] Building C object src/CMakeFiles/proj.dir/pj_transform.c.o
[ 94%] Building C object src/CMakeFiles/proj.dir/pj_tsfn.c.o
[ 94%] Building C object src/CMakeFiles/proj.dir/pj_units.c.o
[ 95%] Building C object src/CMakeFiles/proj.dir/pj_utils.c.o
[ 95%] Building C object src/CMakeFiles/proj.dir/pj_zpoly1.c.o
[ 96%] Building C object src/CMakeFiles/proj.dir/proj_mdist.c.o
[ 96%] Building C object src/CMakeFiles/proj.dir/proj_rouss.c.o
[ 97%] Building C object src/CMakeFiles/proj.dir/rtodms.c.o
[ 97%] Building C object src/CMakeFiles/proj.dir/vector1.c.o
[ 98%] Building C object src/CMakeFiles/proj.dir/pj_strtod.c.o
[100%] Linking C static library ../lib/libproj.a
github.com/cockroachdb/gostdlib/x/tools/internal/semver
go.mongodb.org/mongo-driver/bson/bsonoptions
go.mongodb.org/mongo-driver/bson/bsontype
golang.org/x/sys/internal/unsafeheader
google.golang.org/protobuf/internal/flags
google.golang.org/protobuf/internal/set
github.com/grpc-ecosystem/grpc-gateway/internal/casing
github.com/pseudomuto/protoc-gen-doc/extensions
honnef.co/go/tools/arg
github.com/josharian/intern
golang.org/x/text/transform
github.com/cockroachdb/gostdlib/go/printer
github.com/cockroachdb/crlfmt/internal/parser
github.com/cockroachdb/gostdlib/x/tools/go/ast/astutil
github.com/cockroachdb/gostdlib/x/tools/go/internal/packagesdriver
github.com/client9/misspell
github.com/cockroachdb/crlfmt/internal/render
github.com/cockroachdb/gostdlib/x/tools/internal/fastwalk
github.com/cockroachdb/gostdlib/x/tools/internal/span
github.com/cockroachdb/gostdlib/x/tools/internal/module
github.com/cockroachdb/ttycolor
github.com/cockroachdb/gostdlib/x/tools/internal/gopathwalk
github.com/golang/mock/mockgen/model
golang.org/x/mod/internal/lazyregexp
golang.org/x/mod/module
golang.org/x/tools/internal/typeparams
golang.org/x/tools/go/ast/astutil
golang.org/x/tools/internal/fastwalk
github.com/cockroachdb/gostdlib/x/tools/go/packages
github.com/cockroachdb/stress
github.com/mattn/go-zglob/fastwalk
github.com/cockroachdb/gostdlib/go/format
github.com/cockroachdb/gostdlib/cmd/gofmt
golang.org/x/mod/modfile
golang.org/x/tools/internal/gopathwalk
github.com/mattn/go-zglob
github.com/go-openapi/analysis/internal
github.com/goware/modvendor
github.com/mailru/easyjson/jlexer
github.com/cockroachdb/gostdlib/x/tools/internal/imports
golang.org/x/tools/internal/imports
github.com/mailru/easyjson/buffer
gopkg.in/yaml.v2
github.com/mailru/easyjson/jwriter
github.com/PuerkitoBio/urlesc
golang.org/x/text/unicode/bidi
golang.org/x/text/unicode/norm
golang.org/x/text/width
github.com/client9/misspell/cmd/misspell
github.com/asaskevich/govalidator
github.com/go-openapi/errors
golang.org/x/text/secure/bidirule
github.com/mitchellh/mapstructure
go.mongodb.org/mongo-driver/bson/primitive
golang.org/x/net/idna
golang.org/x/tools/imports
github.com/golang/mock/mockgen
github.com/go-stack/stack
github.com/go-openapi/runtime/logger
github.com/go-openapi/swag
github.com/cockroachdb/gostdlib/x/tools/imports
github.com/cockroachdb/gostdlib/x/tools/cmd/goimports
github.com/PuerkitoBio/purell
go.mongodb.org/mongo-driver/x/bsonx/bsoncore
github.com/cockroachdb/crlfmt
github.com/go-openapi/runtime/middleware/denco
github.com/go-openapi/runtime/middleware/header
github.com/go-openapi/inflect
golang.org/x/sys/unix
github.com/go-openapi/jsonpointer
github.com/go-openapi/loads/fmts
github.com/hashicorp/hcl/hcl/strconv
github.com/go-openapi/jsonreference
github.com/hashicorp/hcl/hcl/token
go.mongodb.org/mongo-driver/bson/bsonrw
github.com/go-openapi/spec
github.com/hashicorp/hcl/hcl/ast
github.com/hashicorp/hcl/hcl/scanner
github.com/hashicorp/hcl/json/token
github.com/hashicorp/hcl/hcl/parser
github.com/magiconair/properties
github.com/hashicorp/hcl/json/scanner
github.com/hashicorp/hcl/json/parser
github.com/hashicorp/hcl/hcl/printer
github.com/pelletier/go-toml
github.com/spf13/afero/mem
github.com/spf13/cast
github.com/fsnotify/fsnotify
github.com/hashicorp/hcl
go.mongodb.org/mongo-driver/bson/bsoncodec
github.com/spf13/jwalterweatherman
github.com/spf13/afero
github.com/subosito/gotenv
gopkg.in/ini.v1
github.com/jessevdk/go-flags
github.com/felixge/httpsnoop
github.com/toqueteos/webbrowser
github.com/go-swagger/go-swagger/cmd/swagger/commands/diff
github.com/go-swagger/go-swagger/codescan
github.com/go-swagger/go-swagger/cmd/swagger/commands/initcmd
github.com/gorilla/handlers
github.com/spf13/viper
github.com/golang/glog
google.golang.org/protobuf/internal/detrand
google.golang.org/protobuf/internal/pragma
google.golang.org/protobuf/internal/version
go.mongodb.org/mongo-driver/bson
github.com/ghodss/yaml
google.golang.org/protobuf/internal/errors
github.com/grpc-ecosystem/grpc-gateway/utilities
github.com/kevinburke/go-bindata
google.golang.org/protobuf/encoding/protowire
github.com/kisielk/errcheck/errcheck
golang.org/x/tools/cover
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/httprule
google.golang.org/protobuf/reflect/protoreflect
github.com/mattn/goveralls
github.com/mibk/dupl/suffixtree
github.com/go-openapi/strfmt
github.com/mmatczuk/go_generics/globals
github.com/kevinburke/go-bindata/go-bindata
github.com/kisielk/errcheck
github.com/mibk/dupl/syntax
github.com/mibk/dupl/syntax/golang
github.com/mibk/dupl/output
google.golang.org/protobuf/internal/encoding/messageset
google.golang.org/protobuf/internal/strs
google.golang.org/protobuf/internal/genid
google.golang.org/protobuf/internal/order
google.golang.org/protobuf/reflect/protoregistry
google.golang.org/protobuf/internal/encoding/text
google.golang.org/protobuf/runtime/protoiface
google.golang.org/protobuf/internal/descfmt
github.com/go-openapi/analysis
github.com/go-openapi/runtime
google.golang.org/protobuf/proto
google.golang.org/protobuf/internal/descopts
google.golang.org/protobuf/internal/encoding/json
github.com/mibk/dupl/job
google.golang.org/protobuf/internal/encoding/defval
github.com/mibk/dupl
github.com/go-openapi/runtime/security
github.com/mmatczuk/go_generics/cmd/go_generics
github.com/Masterminds/goutils
google.golang.org/protobuf/encoding/prototext
google.golang.org/protobuf/internal/filedesc
github.com/Masterminds/semver
github.com/google/uuid
github.com/go-openapi/loads
github.com/huandu/xstrings
github.com/imdario/mergo
github.com/mitchellh/reflectwalk
golang.org/x/crypto/pbkdf2
github.com/go-openapi/runtime/middleware/untyped
github.com/go-openapi/validate
golang.org/x/crypto/scrypt
github.com/mitchellh/copystructure
github.com/mwitkow/go-proto-validators
github.com/wadey/gocovmerge
golang.org/x/lint
golang.org/x/perf/internal/stats
golang.org/x/perf/storage/benchfmt
github.com/Masterminds/sprig
golang.org/x/tools/cmd/goyacc
golang.org/x/tools/cmd/stringer
google.golang.org/protobuf/internal/encoding/tag
google.golang.org/protobuf/encoding/protojson
google.golang.org/protobuf/internal/impl
golang.org/x/perf/benchstat
golang.org/x/lint/golint
golang.org/x/perf/cmd/benchstat
golang.org/x/tools/internal/lsp/fuzzy
golang.org/x/tools/internal/analysisinternal
golang.org/x/tools/go/ast/inspector
github.com/go-openapi/runtime/middleware
github.com/go-swagger/go-swagger/generator
golang.org/x/tools/go/analysis
golang.org/x/tools/internal/span
golang.org/x/tools/go/analysis/passes/inspect
golang.org/x/tools/go/analysis/internal/analysisflags
golang.org/x/tools/go/types/objectpath
github.com/BurntSushi/toml
golang.org/x/tools/go/analysis/passes/shadow
golang.org/x/tools/go/types/typeutil
honnef.co/go/tools/internal/robustio
golang.org/x/tools/go/analysis/internal/checker
honnef.co/go/tools/internal/renameio
honnef.co/go/tools/loader
golang.org/x/tools/go/analysis/internal/facts
honnef.co/go/tools/ir
honnef.co/go/tools/internal/cache
golang.org/x/tools/go/buildutil
golang.org/x/tools/go/analysis/unitchecker
honnef.co/go/tools/version
honnef.co/go/tools/go/types/typeutil
honnef.co/go/tools/deprecated
golang.org/x/tools/go/internal/cgo
honnef.co/go/tools/printf
honnef.co/go/tools/config
golang.org/x/tools/go/loader
golang.org/x/tools/go/analysis/singlechecker
github.com/twitchtv/twirp/internal/contextkeys
golang.org/x/net/internal/timeseries
google.golang.org/grpc/backoff
golang.org/x/tools/go/analysis/passes/shadow/cmd/shadow
github.com/twitchtv/twirp
github.com/twitchtv/twirp/ctxsetters
google.golang.org/grpc/internal/grpclog
google.golang.org/grpc/attributes
google.golang.org/protobuf/internal/filetype
golang.org/x/net/trace
google.golang.org/grpc/serviceconfig
google.golang.org/grpc/grpclog
google.golang.org/grpc/metadata
google.golang.org/grpc/internal/grpcrand
google.golang.org/grpc/codes
google.golang.org/protobuf/runtime/protoimpl
google.golang.org/grpc/encoding
google.golang.org/grpc/connectivity
google.golang.org/grpc/internal/credentials
github.com/go-swagger/go-swagger/cmd/swagger/commands/generate
google.golang.org/grpc/internal/backoff
google.golang.org/grpc/internal/balancerload
google.golang.org/grpc/internal/buffer
google.golang.org/protobuf/types/descriptorpb
google.golang.org/protobuf/types/known/durationpb
google.golang.org/protobuf/types/known/timestamppb
google.golang.org/protobuf/types/known/anypb
google.golang.org/grpc/internal/envconfig
github.com/go-swagger/go-swagger/cmd/swagger/commands
github.com/golang/protobuf/ptypes/duration
google.golang.org/grpc/internal/grpcsync
github.com/golang/protobuf/ptypes/timestamp
github.com/bufbuild/buf/internal/gen/proto/go/buf/alpha/module/v1alpha1
github.com/golang/protobuf/ptypes/any
google.golang.org/genproto/googleapis/rpc/status
github.com/go-swagger/go-swagger/cmd/swagger
golang.org/x/net/http/httpguts
golang.org/x/net/http2/hpack
google.golang.org/grpc/internal/syscall
google.golang.org/grpc/keepalive
google.golang.org/grpc/stats
google.golang.org/grpc/tap
github.com/bufbuild/buf/internal/pkg/rpc
github.com/bufbuild/buf/internal/pkg/rpc/rpcheader
go.opencensus.io/resource
go.opencensus.io/tag
go.opencensus.io/internal/tagencoding
google.golang.org/protobuf/reflect/protodesc
google.golang.org/protobuf/types/pluginpb
github.com/golang/protobuf/protoc-gen-go/descriptor
github.com/bufbuild/buf/internal/gen/proto/go/buf/alpha/api/v1alpha1
google.golang.org/genproto/googleapis/api/annotations
golang.org/x/net/http2
honnef.co/go/tools/functions
honnef.co/go/tools/internal/passes/buildir
honnef.co/go/tools/ir/irutil
github.com/golang/protobuf/protoc-gen-go/plugin
go.opencensus.io/metric/metricdata
github.com/pseudomuto/protoc-gen-doc/extensions/google_api_http
go.opencensus.io/stats/internal
github.com/golang/groupcache/lru
honnef.co/go/tools/facts
go.opencensus.io/metric/metricproducer
go.opencensus.io/stats
go.opencensus.io
go.opencensus.io/internal
go.opencensus.io/trace/internal
go.opencensus.io/trace/tracestate
go.uber.org/atomic
go.opencensus.io/stats/view
go.uber.org/zap/buffer
honnef.co/go/tools/lint
github.com/golang/protobuf/proto
go.opencensus.io/trace
go.uber.org/zap/internal/bufferpool
go.uber.org/zap/internal/color
go.uber.org/multierr
go.uber.org/zap/internal/exit
github.com/bufbuild/buf/internal/pkg/ioextended
go.uber.org/zap/zapcore
github.com/bufbuild/buf/internal/pkg/rpc/rpchttp
github.com/bufbuild/buf/internal/pkg/rpc/rpctwirp
go.opencensus.io/trace/propagation
honnef.co/go/tools/lint/lintutil/format
honnef.co/go/tools/code
honnef.co/go/tools/pattern
honnef.co/go/tools/report
honnef.co/go/tools/lint/lintutil
github.com/grpc-ecosystem/grpc-gateway/codegenerator
github.com/golang/protobuf/jsonpb
github.com/pseudomuto/protokit
github.com/envoyproxy/protoc-gen-validate/validate
github.com/pseudomuto/protoc-gen-doc/extensions/validator_field
honnef.co/go/tools/unused
google.golang.org/grpc/credentials
google.golang.org/grpc/encoding/proto
github.com/golang/protobuf/ptypes
github.com/pseudomuto/protoc-gen-doc
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/descriptor
google.golang.org/grpc/resolver
google.golang.org/grpc/internal
google.golang.org/grpc/balancer
github.com/pseudomuto/protoc-gen-doc/extensions/envoyproxy_validate
google.golang.org/grpc/binarylog/grpc_binarylog_v1
google.golang.org/grpc/balancer/base
github.com/pseudomuto/protoc-gen-doc/extensions/lyft_validate
google.golang.org/grpc/internal/grpcutil
google.golang.org/grpc/balancer/roundrobin
google.golang.org/grpc/internal/status
google.golang.org/grpc/internal/channelz
honnef.co/go/tools/edit
github.com/pseudomuto/protoc-gen-doc/cmd/protoc-gen-doc
honnef.co/go/tools/lint/lintdsl
google.golang.org/grpc/internal/serviceconfig
google.golang.org/grpc/balancer/grpclb/state
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/generator
google.golang.org/grpc/internal/resolver
google.golang.org/grpc/status
honnef.co/go/tools/internal/sharedcheck
honnef.co/go/tools/stylecheck
google.golang.org/grpc/internal/resolver/dns
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/internal/gengateway
google.golang.org/grpc/internal/binarylog
google.golang.org/grpc/internal/resolver/passthrough
honnef.co/go/tools/simple
honnef.co/go/tools/staticcheck
google.golang.org/grpc/internal/transport/networktype
google.golang.org/grpc/internal/metadata
google.golang.org/grpc/internal/resolver/unix
google.golang.org/grpc/peer
go.opencensus.io/plugin/ocgrpc
google.golang.org/grpc/internal/transport
go.uber.org/zap
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway
go.opencensus.io/plugin/ochttp/propagation/b3
go.opencensus.io/plugin/ochttp
github.com/bufbuild/buf/internal/pkg/transport/twirp/twirpclient
github.com/bufbuild/buf/internal/pkg/stringutil
github.com/bufbuild/buf/internal/pkg/normalpath
github.com/bufbuild/buf/internal/pkg/diff
github.com/bufbuild/buf/internal/pkg/protodescriptor
github.com/bufbuild/buf/internal/pkg/storage/storageutil
github.com/bufbuild/buf/internal/pkg/thread
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule/internal
github.com/bufbuild/buf/internal/buf/bufcore/internal/bufcorevalidate
github.com/bufbuild/buf/internal/pkg/storage
gopkg.in/yaml.v3
github.com/bufbuild/buf/internal/pkg/netextended
github.com/bufbuild/buf/internal/pkg/observability
github.com/bufbuild/buf/internal/pkg/prototime
github.com/bufbuild/buf/internal/pkg/transport/http/httpclient
github.com/gofrs/uuid
honnef.co/go/tools/cmd/staticcheck
github.com/bufbuild/buf/internal/pkg/interrupt
github.com/bufbuild/buf/internal/buf/bufcore
github.com/bufbuild/buf/internal/pkg/storage/storagemem
google.golang.org/grpc
github.com/bufbuild/buf/internal/pkg/uuidutil
github.com/bufbuild/buf/internal/pkg/app
github.com/bufbuild/buf/internal/pkg/netconfig
github.com/bufbuild/buf/internal/buf/bufanalysis
github.com/bufbuild/buf/internal/buf/bufcheck
github.com/bufbuild/buf/internal/pkg/protosource
github.com/bufbuild/buf/internal/pkg/protoversion
github.com/bufbuild/buf/internal/gen/proto/go/buf/alpha/image/v1
github.com/bufbuild/buf/internal/pkg/osextended
github.com/bufbuild/buf/internal/gen/data/datawkt
google.golang.org/protobuf/types/known/emptypb
github.com/bufbuild/buf/internal/pkg/filepathextended
google.golang.org/protobuf/types/known/structpb
github.com/bufbuild/buf/internal/pkg/storage/storageos
github.com/golang/protobuf/ptypes/empty
google.golang.org/protobuf/types/known/wrapperspb
github.com/jhump/protoreflect/internal
github.com/golang/protobuf/ptypes/struct
github.com/bufbuild/buf/internal/pkg/encoding
github.com/golang/protobuf/ptypes/wrappers
github.com/jhump/protoreflect/internal/codec
github.com/jhump/protoreflect/desc/protoparse/ast
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule
github.com/bufbuild/buf/internal/pkg/app/appname
github.com/bufbuild/buf/internal/buf/bufcheck/internal
github.com/jhump/protoreflect/desc/internal
github.com/bufbuild/buf/internal/gen/proto/go/buf/alpha/registry/v1alpha1
github.com/bufbuild/buf/internal/pkg/rpc/rpcgrpc
github.com/bufbuild/buf/internal/pkg/transport/grpc/grpcclient
github.com/bufbuild/buf/internal/pkg/cert/certclient
github.com/bufbuild/buf/internal/buf/bufcheck/bufbreaking/internal/bufbreakingcheck
github.com/bufbuild/buf/internal/buf/bufcheck/buflint/internal/buflintcheck
github.com/jhump/protoreflect/desc
github.com/bufbuild/buf/internal/buf/bufapp
google.golang.org/protobuf/types/known/sourcecontextpb
github.com/bufbuild/buf/internal/buf/bufcore/bufimage
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule/bufmodulebuild
google.golang.org/protobuf/types/known/typepb
github.com/bufbuild/buf/internal/buf/bufcheck/buflint/internal/buflintbuild
github.com/bufbuild/buf/internal/buf/bufcheck/bufbreaking/internal/bufbreakingbuild
github.com/bufbuild/buf/internal/buf/bufcheck/buflint/internal/buflintv1beta1
google.golang.org/protobuf/types/known/fieldmaskpb
github.com/bufbuild/buf/internal/buf/bufcore/bufimage/bufimageutil
google.golang.org/genproto/protobuf/source_context
github.com/bufbuild/buf/internal/buf/bufcheck/bufbreaking/internal/bufbreakingv1beta1
github.com/gofrs/flock
google.golang.org/protobuf/types/known/apipb
google.golang.org/genproto/protobuf/ptype
google.golang.org/genproto/protobuf/field_mask
github.com/bufbuild/buf/internal/pkg/tmp
github.com/bufbuild/buf/internal/buf/bufcheck/buflint
github.com/jhump/protoreflect/codec
github.com/bufbuild/buf/internal/pkg/filelock
github.com/bufbuild/buf/internal/pkg/git
github.com/bufbuild/buf/internal/buf/bufcheck/bufbreaking
google.golang.org/genproto/protobuf/api
github.com/bgentry/go-netrc/netrc
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule/bufmodulecache
github.com/klauspost/compress/flate
github.com/bufbuild/buf/internal/buf/bufconfig
github.com/golang/snappy
github.com/bufbuild/buf/internal/pkg/netrc
github.com/klauspost/compress/fse
github.com/klauspost/compress/zstd/internal/xxhash
github.com/bufbuild/buf/internal/pkg/httpauth
google.golang.org/protobuf/types/dynamicpb
github.com/jhump/protoreflect/dynamic
github.com/bufbuild/buf/internal/buf/bufwork
github.com/bufbuild/buf/internal/buf/buftransport
github.com/spf13/cobra
github.com/bufbuild/buf/internal/pkg/zaputil
github.com/klauspost/compress/huff0
github.com/bufbuild/buf/internal/pkg/observability/observabilityzap
github.com/bufbuild/buf/internal/pkg/app/applog
github.com/pkg/profile
github.com/bufbuild/buf/internal/pkg/rpc/rpcauth
github.com/bufbuild/buf/internal/pkg/protoencoding
github.com/bufbuild/buf/internal/pkg/app/appflag
github.com/bufbuild/buf/internal/buf/bufcore/bufimage/bufimagemodify
github.com/bufbuild/buf/internal/pkg/app/appproto
github.com/klauspost/compress/zstd
github.com/bufbuild/buf/internal/pkg/app/appcmd
github.com/klauspost/pgzip
github.com/klauspost/compress/zip
github.com/bufbuild/buf/internal/buf/cmd/buf/command/config/internal
github.com/bufbuild/buf/internal/pkg/app/appproto/appprotoexec
github.com/bufbuild/buf/internal/buf/cmd/buf/command/config/configlsbreakingrules
github.com/bufbuild/buf/internal/buf/cmd/buf/command/config/configlslintrules
github.com/jhump/protoreflect/desc/protoparse
github.com/bufbuild/buf/internal/pkg/storage/storagearchive
github.com/bufbuild/buf/internal/pkg/app/appproto/appprotoos
github.com/bufbuild/buf/internal/buf/bufgen
github.com/bufbuild/buf/internal/buf/buffetch/internal
github.com/bufbuild/buf/internal/buf/buffetch
github.com/bufbuild/buf/internal/gen/proto/api/buf/alpha/registry/v1alpha1/registryv1alpha1api
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule/bufmoduleprotoparse
github.com/bufbuild/buf/internal/gen/proto/apiclient/buf/alpha/registry/v1alpha1/registryv1alpha1apiclient
github.com/bufbuild/buf/internal/buf/bufcore/bufimage/bufimagebuild
github.com/bufbuild/buf/internal/buf/bufapimodule
github.com/bufbuild/buf/internal/buf/bufprint
github.com/bufbuild/buf/internal/gen/proto/apiclienttwirp/buf/alpha/registry/v1alpha1/registryv1alpha1apiclienttwirp
github.com/bufbuild/buf/internal/gen/proto/apiclientgrpc/buf/alpha/registry/v1alpha1/registryv1alpha1apiclientgrpc
github.com/bufbuild/buf/internal/buf/bufwire
github.com/bufbuild/buf/internal/buf/bufapiclient
github.com/bufbuild/buf/internal/buf/bufcli
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/mod/modexport
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/mod/modinit
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/mod/modupdate
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/push
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/branch/branchcreate
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/branch/branchlist
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/organization/organizationcreate
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/organization/organizationdelete
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/organization/organizationget
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/repository/repositorycreate
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/repository/repositorydelete
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/repository/repositoryget
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/repository/repositorylist
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/tag/tagcreate
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/registry/tag/taglist
github.com/bufbuild/buf/internal/buf/cmd/buf/command/breaking
github.com/bufbuild/buf/internal/buf/cmd/buf/command/build
github.com/bufbuild/buf/internal/buf/cmd/buf/command/convert
github.com/bufbuild/buf/internal/buf/cmd/buf/command/generate
github.com/bufbuild/buf/internal/buf/cmd/buf/command/lint
github.com/bufbuild/buf/internal/buf/cmd/buf/command/lsfiles
github.com/bufbuild/buf/internal/buf/cmd/buf/command/protoc
github.com/bufbuild/buf/internal/buf/cmd/buf
github.com/bufbuild/buf/cmd/buf
touch bin/.bootstrap
rm -rf /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos
mkdir -p /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos
cd /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos && \
  cmake -DCMAKE_TARGET_MESSAGES=OFF   /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/geos -DCMAKE_BUILD_TYPE=Release -DCMAKE_C_FLAGS=-fPIC -DCMAKE_CXX_FLAGS=-fPIC
-- GEOS: Build type: Release
-- GEOS: Run-time output: /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos/bin
-- GEOS: Archives output: /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos/lib
-- The C compiler identification is GNU 10.3.0
-- The CXX compiler identification is GNU 10.3.0
-- Detecting C compiler ABI info
-- Detecting C compiler ABI info - done
-- Check for working C compiler: /nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/gcc - skipped
-- Detecting C compile features
-- Detecting C compile features - done
-- Detecting CXX compiler ABI info
-- Detecting CXX compiler ABI info - done
-- Check for working CXX compiler: /nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin/g++ - skipped
-- Detecting CXX compile features
-- Detecting CXX compile features - done
-- GEOS: Version 3.8.1
-- GEOS: C API Version 1.13.3
-- GEOS: JTS port 1.13.0
-- GEOS: Require C++11
-- GEOS: Configured 'dist' target
-- GEOS: Configured 'distcheck' target
-- Configuring done
-- Generating done
-- Build files have been written to: /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos
mkdir /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos/capi/geos
cp /build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/c-deps/geos/include/geos/export.h /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos/capi/geos
[  1%] Building CXX object CMakeFiles/geos.dir/src/algorithm/Angle.cpp.o
[  1%] Building CXX object CMakeFiles/geos.dir/src/algorithm/Area.cpp.o
[  1%] Building CXX object CMakeFiles/geos.dir/src/algorithm/BoundaryNodeRule.cpp.o
[  1%] Building CXX object CMakeFiles/geos.dir/src/algorithm/CGAlgorithmsDD.cpp.o
[  1%] Building CXX object CMakeFiles/geos.dir/src/algorithm/Centroid.cpp.o
[  3%] Building CXX object CMakeFiles/geos.dir/src/algorithm/ConvexHull.cpp.o
[  3%] Building CXX object CMakeFiles/geos.dir/src/algorithm/Distance.cpp.o
[  3%] Building CXX object CMakeFiles/geos.dir/src/algorithm/HCoordinate.cpp.o
[  3%] Building CXX object CMakeFiles/geos.dir/src/algorithm/InteriorPointArea.cpp.o
[  3%] Building CXX object CMakeFiles/geos.dir/src/algorithm/InteriorPointLine.cpp.o
[  4%] Building CXX object CMakeFiles/geos.dir/src/algorithm/InteriorPointPoint.cpp.o
[  4%] Building CXX object CMakeFiles/geos.dir/src/algorithm/Intersection.cpp.o
[  4%] Building CXX object CMakeFiles/geos.dir/src/algorithm/Length.cpp.o
[  4%] Building CXX object CMakeFiles/geos.dir/src/algorithm/LineIntersector.cpp.o
[  4%] Building CXX object CMakeFiles/geos.dir/src/algorithm/MinimumBoundingCircle.cpp.o
[  6%] Building CXX object CMakeFiles/geos.dir/src/algorithm/MinimumDiameter.cpp.o
[  6%] Building CXX object CMakeFiles/geos.dir/src/algorithm/NotRepresentableException.cpp.o
[  6%] Building CXX object CMakeFiles/geos.dir/src/algorithm/Orientation.cpp.o
[  6%] Building CXX object CMakeFiles/geos.dir/src/algorithm/PointLocation.cpp.o
[  6%] Building CXX object CMakeFiles/geos.dir/src/algorithm/PointLocator.cpp.o
[  8%] Building CXX object CMakeFiles/geos.dir/src/algorithm/RayCrossingCounter.cpp.o
[  8%] Building CXX object CMakeFiles/geos.dir/src/algorithm/RayCrossingCounterDD.cpp.o
[  8%] Building CXX object CMakeFiles/geos.dir/src/algorithm/RobustDeterminant.cpp.o
[  8%] Building CXX object CMakeFiles/geos.dir/src/algorithm/SimplePointInRing.cpp.o
[  8%] Building CXX object CMakeFiles/geos.dir/src/algorithm/distance/DiscreteFrechetDistance.cpp.o
[  9%] Building CXX object CMakeFiles/geos.dir/src/algorithm/distance/DiscreteHausdorffDistance.cpp.o
[  9%] Building CXX object CMakeFiles/geos.dir/src/algorithm/distance/DistanceToPoint.cpp.o
[  9%] Building CXX object CMakeFiles/geos.dir/src/algorithm/locate/IndexedPointInAreaLocator.cpp.o
[  9%] Building CXX object CMakeFiles/geos.dir/src/algorithm/locate/PointOnGeometryLocator.cpp.o
[  9%] Building CXX object CMakeFiles/geos.dir/src/algorithm/locate/SimplePointInAreaLocator.cpp.o
[ 11%] Building CXX object CMakeFiles/geos.dir/src/geom/Coordinate.cpp.o
[ 11%] Building CXX object CMakeFiles/geos.dir/src/geom/CoordinateArraySequence.cpp.o
[ 11%] Building CXX object CMakeFiles/geos.dir/src/geom/CoordinateArraySequenceFactory.cpp.o
[ 11%] Building CXX object CMakeFiles/geos.dir/src/geom/CoordinateSequence.cpp.o
[ 11%] Building CXX object CMakeFiles/geos.dir/src/geom/DefaultCoordinateSequenceFactory.cpp.o
[ 13%] Building CXX object CMakeFiles/geos.dir/src/geom/Dimension.cpp.o
[ 13%] Building CXX object CMakeFiles/geos.dir/src/geom/Envelope.cpp.o
[ 13%] Building CXX object CMakeFiles/geos.dir/src/geom/Geometry.cpp.o
[ 13%] Building CXX object CMakeFiles/geos.dir/src/geom/GeometryCollection.cpp.o
[ 13%] Building CXX object CMakeFiles/geos.dir/src/geom/GeometryComponentFilter.cpp.o
[ 14%] Building CXX object CMakeFiles/geos.dir/src/geom/GeometryFactory.cpp.o
[ 14%] Building CXX object CMakeFiles/geos.dir/src/geom/IntersectionMatrix.cpp.o
[ 14%] Building CXX object CMakeFiles/geos.dir/src/geom/LineSegment.cpp.o
[ 14%] Building CXX object CMakeFiles/geos.dir/src/geom/LineString.cpp.o
[ 14%] Building CXX object CMakeFiles/geos.dir/src/geom/LinearRing.cpp.o
[ 16%] Building CXX object CMakeFiles/geos.dir/src/geom/Location.cpp.o
[ 16%] Building CXX object CMakeFiles/geos.dir/src/geom/MultiLineString.cpp.o
[ 16%] Building CXX object CMakeFiles/geos.dir/src/geom/MultiPoint.cpp.o
[ 16%] Building CXX object CMakeFiles/geos.dir/src/geom/MultiPolygon.cpp.o
[ 16%] Building CXX object CMakeFiles/geos.dir/src/geom/Point.cpp.o
[ 18%] Building CXX object CMakeFiles/geos.dir/src/geom/Polygon.cpp.o
[ 18%] Building CXX object CMakeFiles/geos.dir/src/geom/PrecisionModel.cpp.o
[ 18%] Building CXX object CMakeFiles/geos.dir/src/geom/Triangle.cpp.o
[ 18%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/AbstractPreparedPolygonContains.cpp.o
[ 18%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/BasicPreparedGeometry.cpp.o
[ 19%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedGeometry.cpp.o
[ 19%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedGeometryFactory.cpp.o
[ 19%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedLineString.cpp.o
[ 19%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedLineStringIntersects.cpp.o
[ 19%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedPoint.cpp.o
[ 21%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedPolygon.cpp.o
[ 21%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedPolygonContains.cpp.o
[ 21%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedPolygonContainsProperly.cpp.o
[ 21%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedPolygonCovers.cpp.o
[ 21%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedPolygonIntersects.cpp.o
[ 22%] Building CXX object CMakeFiles/geos.dir/src/geom/prep/PreparedPolygonPredicate.cpp.o
[ 22%] Building CXX object CMakeFiles/geos.dir/src/geom/util/ComponentCoordinateExtracter.cpp.o
[ 22%] Building CXX object CMakeFiles/geos.dir/src/geom/util/CoordinateOperation.cpp.o
[ 22%] Building CXX object CMakeFiles/geos.dir/src/geom/util/Densifier.cpp.o
[ 22%] Building CXX object CMakeFiles/geos.dir/src/geom/util/GeometryCombiner.cpp.o
[ 24%] Building CXX object CMakeFiles/geos.dir/src/geom/util/GeometryEditor.cpp.o
[ 24%] Building CXX object CMakeFiles/geos.dir/src/geom/util/GeometryTransformer.cpp.o
[ 24%] Building CXX object CMakeFiles/geos.dir/src/geom/util/LinearComponentExtracter.cpp.o
[ 24%] Building CXX object CMakeFiles/geos.dir/src/geom/util/PointExtracter.cpp.o
[ 24%] Building CXX object CMakeFiles/geos.dir/src/geom/util/PolygonExtracter.cpp.o
[ 26%] Building CXX object CMakeFiles/geos.dir/src/geom/util/ShortCircuitedGeometryVisitor.cpp.o
[ 26%] Building CXX object CMakeFiles/geos.dir/src/geom/util/SineStarFactory.cpp.o
[ 26%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/Depth.cpp.o
[ 26%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/DirectedEdge.cpp.o
[ 26%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/DirectedEdgeStar.cpp.o
[ 27%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/Edge.cpp.o
[ 27%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/EdgeEnd.cpp.o
[ 27%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/EdgeEndStar.cpp.o
[ 27%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/EdgeIntersectionList.cpp.o
[ 27%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/EdgeList.cpp.o
[ 29%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/EdgeNodingValidator.cpp.o
[ 29%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/EdgeRing.cpp.o
[ 29%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/GeometryGraph.cpp.o
[ 29%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/GraphComponent.cpp.o
[ 29%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/Label.cpp.o
[ 31%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/Node.cpp.o
[ 31%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/NodeFactory.cpp.o
[ 31%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/NodeMap.cpp.o
[ 31%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/PlanarGraph.cpp.o
[ 31%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/Position.cpp.o
[ 32%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/Quadrant.cpp.o
[ 32%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/TopologyLocation.cpp.o
[ 32%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/index/MonotoneChainEdge.cpp.o
[ 32%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/index/MonotoneChainIndexer.cpp.o
[ 32%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/index/SegmentIntersector.cpp.o
[ 34%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/index/SimpleEdgeSetIntersector.cpp.o
[ 34%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/index/SimpleMCSweepLineIntersector.cpp.o
[ 34%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/index/SimpleSweepLineIntersector.cpp.o
[ 34%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/index/SweepLineEvent.cpp.o
[ 34%] Building CXX object CMakeFiles/geos.dir/src/geomgraph/index/SweepLineSegment.cpp.o
[ 36%] Building CXX object CMakeFiles/geos.dir/src/index/bintree/Bintree.cpp.o
[ 36%] Building CXX object CMakeFiles/geos.dir/src/index/bintree/Interval.cpp.o
[ 36%] Building CXX object CMakeFiles/geos.dir/src/index/bintree/Key.cpp.o
[ 36%] Building CXX object CMakeFiles/geos.dir/src/index/bintree/Node.cpp.o
[ 36%] Building CXX object CMakeFiles/geos.dir/src/index/bintree/NodeBase.cpp.o
[ 37%] Building CXX object CMakeFiles/geos.dir/src/index/bintree/Root.cpp.o
[ 37%] Building CXX object CMakeFiles/geos.dir/src/index/chain/MonotoneChain.cpp.o
[ 37%] Building CXX object CMakeFiles/geos.dir/src/index/chain/MonotoneChainBuilder.cpp.o
[ 37%] Building CXX object CMakeFiles/geos.dir/src/index/chain/MonotoneChainOverlapAction.cpp.o
[ 37%] Building CXX object CMakeFiles/geos.dir/src/index/chain/MonotoneChainSelectAction.cpp.o
[ 39%] Building CXX object CMakeFiles/geos.dir/src/index/intervalrtree/IntervalRTreeBranchNode.cpp.o
[ 39%] Building CXX object CMakeFiles/geos.dir/src/index/intervalrtree/IntervalRTreeLeafNode.cpp.o
[ 39%] Building CXX object CMakeFiles/geos.dir/src/index/intervalrtree/SortedPackedIntervalRTree.cpp.o
[ 39%] Building CXX object CMakeFiles/geos.dir/src/index/quadtree/DoubleBits.cpp.o
[ 39%] Building CXX object CMakeFiles/geos.dir/src/index/quadtree/IntervalSize.cpp.o
[ 40%] Building CXX object CMakeFiles/geos.dir/src/index/quadtree/Key.cpp.o
[ 40%] Building CXX object CMakeFiles/geos.dir/src/index/quadtree/Node.cpp.o
[ 40%] Building CXX object CMakeFiles/geos.dir/src/index/quadtree/NodeBase.cpp.o
[ 40%] Building CXX object CMakeFiles/geos.dir/src/index/quadtree/Quadtree.cpp.o
[ 40%] Building CXX object CMakeFiles/geos.dir/src/index/quadtree/Root.cpp.o
[ 42%] Building CXX object CMakeFiles/geos.dir/src/index/strtree/AbstractSTRtree.cpp.o
[ 42%] Building CXX object CMakeFiles/geos.dir/src/index/strtree/BoundablePair.cpp.o
[ 42%] Building CXX object CMakeFiles/geos.dir/src/index/strtree/EnvelopeUtil.cpp.o
[ 42%] Building CXX object CMakeFiles/geos.dir/src/index/strtree/GeometryItemDistance.cpp.o
[ 42%] Building CXX object CMakeFiles/geos.dir/src/index/strtree/Interval.cpp.o
[ 44%] Building CXX object CMakeFiles/geos.dir/src/index/strtree/SIRtree.cpp.o
[ 44%] Building CXX object CMakeFiles/geos.dir/src/index/strtree/STRtree.cpp.o
[ 44%] Building CXX object CMakeFiles/geos.dir/src/index/sweepline/SweepLineEvent.cpp.o
[ 44%] Building CXX object CMakeFiles/geos.dir/src/index/sweepline/SweepLineIndex.cpp.o
[ 44%] Building CXX object CMakeFiles/geos.dir/src/index/sweepline/SweepLineInterval.cpp.o
[ 45%] Building CXX object CMakeFiles/geos.dir/src/inlines.cpp.o
[ 45%] Building CXX object CMakeFiles/geos.dir/src/io/ByteOrderDataInStream.cpp.o
[ 45%] Building CXX object CMakeFiles/geos.dir/src/io/ByteOrderValues.cpp.o
[ 45%] Building CXX object CMakeFiles/geos.dir/src/io/CLocalizer.cpp.o
[ 45%] Building CXX object CMakeFiles/geos.dir/src/io/ParseException.cpp.o
[ 47%] Building CXX object CMakeFiles/geos.dir/src/io/StringTokenizer.cpp.o
[ 47%] Building CXX object CMakeFiles/geos.dir/src/io/Unload.cpp.o
[ 47%] Building CXX object CMakeFiles/geos.dir/src/io/WKBReader.cpp.o
[ 47%] Building CXX object CMakeFiles/geos.dir/src/io/WKBWriter.cpp.o
[ 47%] Building CXX object CMakeFiles/geos.dir/src/io/WKTReader.cpp.o
[ 49%] Building CXX object CMakeFiles/geos.dir/src/io/WKTWriter.cpp.o
[ 49%] Building CXX object CMakeFiles/geos.dir/src/io/Writer.cpp.o
[ 49%] Building CXX object CMakeFiles/geos.dir/src/linearref/ExtractLineByLocation.cpp.o
[ 49%] Building CXX object CMakeFiles/geos.dir/src/linearref/LengthIndexOfPoint.cpp.o
[ 49%] Building CXX object CMakeFiles/geos.dir/src/linearref/LengthIndexedLine.cpp.o
[ 50%] Building CXX object CMakeFiles/geos.dir/src/linearref/LengthLocationMap.cpp.o
[ 50%] Building CXX object CMakeFiles/geos.dir/src/linearref/LinearGeometryBuilder.cpp.o
[ 50%] Building CXX object CMakeFiles/geos.dir/src/linearref/LinearIterator.cpp.o
[ 50%] Building CXX object CMakeFiles/geos.dir/src/linearref/LinearLocation.cpp.o
[ 50%] Building CXX object CMakeFiles/geos.dir/src/linearref/LocationIndexOfLine.cpp.o
[ 52%] Building CXX object CMakeFiles/geos.dir/src/linearref/LocationIndexOfPoint.cpp.o
[ 52%] Building CXX object CMakeFiles/geos.dir/src/noding/BasicSegmentString.cpp.o
[ 52%] Building CXX object CMakeFiles/geos.dir/src/noding/FastNodingValidator.cpp.o
[ 52%] Building CXX object CMakeFiles/geos.dir/src/noding/FastSegmentSetIntersectionFinder.cpp.o
[ 52%] Building CXX object CMakeFiles/geos.dir/src/noding/GeometryNoder.cpp.o
[ 54%] Building CXX object CMakeFiles/geos.dir/src/noding/IntersectionAdder.cpp.o
[ 54%] Building CXX object CMakeFiles/geos.dir/src/noding/IntersectionFinderAdder.cpp.o
[ 54%] Building CXX object CMakeFiles/geos.dir/src/noding/IteratedNoder.cpp.o
[ 54%] Building CXX object CMakeFiles/geos.dir/src/noding/MCIndexNoder.cpp.o
[ 54%] Building CXX object CMakeFiles/geos.dir/src/noding/MCIndexSegmentSetMutualIntersector.cpp.o
[ 55%] Building CXX object CMakeFiles/geos.dir/src/noding/NodedSegmentString.cpp.o
[ 55%] Building CXX object CMakeFiles/geos.dir/src/noding/NodingIntersectionFinder.cpp.o
[ 55%] Building CXX object CMakeFiles/geos.dir/src/noding/NodingValidator.cpp.o
[ 55%] Building CXX object CMakeFiles/geos.dir/src/noding/Octant.cpp.o
[ 55%] Building CXX object CMakeFiles/geos.dir/src/noding/OrientedCoordinateArray.cpp.o
[ 57%] Building CXX object CMakeFiles/geos.dir/src/noding/ScaledNoder.cpp.o
[ 57%] Building CXX object CMakeFiles/geos.dir/src/noding/SegmentIntersectionDetector.cpp.o
[ 57%] Building CXX object CMakeFiles/geos.dir/src/noding/SegmentNode.cpp.o
[ 57%] Building CXX object CMakeFiles/geos.dir/src/noding/SegmentNodeList.cpp.o
[ 57%] Building CXX object CMakeFiles/geos.dir/src/noding/SegmentString.cpp.o
[ 59%] Building CXX object CMakeFiles/geos.dir/src/noding/SegmentStringUtil.cpp.o
[ 59%] Building CXX object CMakeFiles/geos.dir/src/noding/SimpleNoder.cpp.o
[ 59%] Building CXX object CMakeFiles/geos.dir/src/noding/snapround/HotPixel.cpp.o
[ 59%] Building CXX object CMakeFiles/geos.dir/src/noding/snapround/MCIndexPointSnapper.cpp.o
[ 59%] Building CXX object CMakeFiles/geos.dir/src/noding/snapround/MCIndexSnapRounder.cpp.o
[ 60%] Building CXX object CMakeFiles/geos.dir/src/noding/snapround/SimpleSnapRounder.cpp.o
[ 60%] Building CXX object CMakeFiles/geos.dir/src/operation/GeometryGraphOperation.cpp.o
[ 60%] Building CXX object CMakeFiles/geos.dir/src/operation/IsSimpleOp.cpp.o
[ 60%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/BufferBuilder.cpp.o
[ 60%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/BufferInputLineSimplifier.cpp.o
[ 62%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/BufferOp.cpp.o
[ 62%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/BufferParameters.cpp.o
[ 62%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/BufferSubgraph.cpp.o
[ 62%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/OffsetCurveBuilder.cpp.o
[ 62%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/OffsetCurveSetBuilder.cpp.o
[ 63%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/OffsetSegmentGenerator.cpp.o
[ 63%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/RightmostEdgeFinder.cpp.o
[ 63%] Building CXX object CMakeFiles/geos.dir/src/operation/buffer/SubgraphDepthLocater.cpp.o
[ 63%] Building CXX object CMakeFiles/geos.dir/src/operation/distance/ConnectedElementLocationFilter.cpp.o
[ 63%] Building CXX object CMakeFiles/geos.dir/src/operation/distance/ConnectedElementPointFilter.cpp.o
[ 65%] Building CXX object CMakeFiles/geos.dir/src/operation/distance/DistanceOp.cpp.o
[ 65%] Building CXX object CMakeFiles/geos.dir/src/operation/distance/FacetSequence.cpp.o
[ 65%] Building CXX object CMakeFiles/geos.dir/src/operation/distance/FacetSequenceTreeBuilder.cpp.o
[ 65%] Building CXX object CMakeFiles/geos.dir/src/operation/distance/GeometryLocation.cpp.o
[ 65%] Building CXX object CMakeFiles/geos.dir/src/operation/distance/IndexedFacetDistance.cpp.o
[ 67%] Building CXX object CMakeFiles/geos.dir/src/operation/intersection/Rectangle.cpp.o
[ 67%] Building CXX object CMakeFiles/geos.dir/src/operation/intersection/RectangleIntersection.cpp.o
[ 67%] Building CXX object CMakeFiles/geos.dir/src/operation/intersection/RectangleIntersectionBuilder.cpp.o
[ 67%] Building CXX object CMakeFiles/geos.dir/src/operation/linemerge/EdgeString.cpp.o
[ 67%] Building CXX object CMakeFiles/geos.dir/src/operation/linemerge/LineMergeDirectedEdge.cpp.o
[ 68%] Building CXX object CMakeFiles/geos.dir/src/operation/linemerge/LineMergeEdge.cpp.o
[ 68%] Building CXX object CMakeFiles/geos.dir/src/operation/linemerge/LineMergeGraph.cpp.o
[ 68%] Building CXX object CMakeFiles/geos.dir/src/operation/linemerge/LineMerger.cpp.o
[ 68%] Building CXX object CMakeFiles/geos.dir/src/operation/linemerge/LineSequencer.cpp.o
[ 68%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/EdgeSetNoder.cpp.o
[ 70%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/ElevationMatrix.cpp.o
[ 70%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/ElevationMatrixCell.cpp.o
[ 70%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/LineBuilder.cpp.o
[ 70%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/MaximalEdgeRing.cpp.o
[ 70%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/MinimalEdgeRing.cpp.o
[ 72%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/OverlayNodeFactory.cpp.o
[ 72%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/OverlayOp.cpp.o
[ 72%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/PointBuilder.cpp.o
[ 72%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/PolygonBuilder.cpp.o
[ 72%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/snap/GeometrySnapper.cpp.o
[ 73%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/snap/LineStringSnapper.cpp.o
[ 73%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/snap/SnapIfNeededOverlayOp.cpp.o
[ 73%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/snap/SnapOverlayOp.cpp.o
[ 73%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/validate/FuzzyPointLocator.cpp.o
[ 73%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/validate/OffsetPointGenerator.cpp.o
[ 75%] Building CXX object CMakeFiles/geos.dir/src/operation/overlay/validate/OverlayResultValidator.cpp.o
[ 75%] Building CXX object CMakeFiles/geos.dir/src/operation/polygonize/BuildArea.cpp.o
[ 75%] Building CXX object CMakeFiles/geos.dir/src/operation/polygonize/EdgeRing.cpp.o
[ 75%] Building CXX object CMakeFiles/geos.dir/src/operation/polygonize/HoleAssigner.cpp.o
[ 75%] Building CXX object CMakeFiles/geos.dir/src/operation/polygonize/PolygonizeDirectedEdge.cpp.o
[ 77%] Building CXX object CMakeFiles/geos.dir/src/operation/polygonize/PolygonizeEdge.cpp.o
[ 77%] Building CXX object CMakeFiles/geos.dir/src/operation/polygonize/PolygonizeGraph.cpp.o
[ 77%] Building CXX object CMakeFiles/geos.dir/src/operation/polygonize/Polygonizer.cpp.o
[ 77%] Building CXX object CMakeFiles/geos.dir/src/operation/predicate/RectangleContains.cpp.o
[ 77%] Building CXX object CMakeFiles/geos.dir/src/operation/predicate/RectangleIntersects.cpp.o
[ 78%] Building CXX object CMakeFiles/geos.dir/src/operation/predicate/SegmentIntersectionTester.cpp.o
[ 78%] Building CXX object CMakeFiles/geos.dir/src/operation/relate/EdgeEndBuilder.cpp.o
[ 78%] Building CXX object CMakeFiles/geos.dir/src/operation/relate/EdgeEndBundle.cpp.o
[ 78%] Building CXX object CMakeFiles/geos.dir/src/operation/relate/EdgeEndBundleStar.cpp.o
[ 80%] Building CXX object CMakeFiles/geos.dir/src/operation/relate/RelateComputer.cpp.o
[ 80%] Building CXX object CMakeFiles/geos.dir/src/operation/relate/RelateNode.cpp.o
[ 80%] Building CXX object CMakeFiles/geos.dir/src/operation/relate/RelateNodeFactory.cpp.o
[ 80%] Building CXX object CMakeFiles/geos.dir/src/operation/relate/RelateNodeGraph.cpp.o
[ 80%] Building CXX object CMakeFiles/geos.dir/src/operation/relate/RelateOp.cpp.o
[ 81%] Building CXX object CMakeFiles/geos.dir/src/operation/sharedpaths/SharedPathsOp.cpp.o
[ 81%] Building CXX object CMakeFiles/geos.dir/src/operation/union/CascadedPolygonUnion.cpp.o
[ 81%] Building CXX object CMakeFiles/geos.dir/src/operation/union/CascadedUnion.cpp.o
[ 81%] Building CXX object CMakeFiles/geos.dir/src/operation/union/CoverageUnion.cpp.o
[ 81%] Building CXX object CMakeFiles/geos.dir/src/operation/union/OverlapUnion.cpp.o
[ 83%] Building CXX object CMakeFiles/geos.dir/src/operation/union/PointGeometryUnion.cpp.o
[ 83%] Building CXX object CMakeFiles/geos.dir/src/operation/union/UnaryUnionOp.cpp.o
[ 83%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/ConnectedInteriorTester.cpp.o
[ 83%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/ConsistentAreaTester.cpp.o
[ 83%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/IndexedNestedRingTester.cpp.o
[ 85%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/IsValidOp.cpp.o
[ 85%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/MakeValid.cpp.o
[ 85%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/QuadtreeNestedRingTester.cpp.o
[ 85%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/RepeatedPointRemover.cpp.o
[ 85%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/RepeatedPointTester.cpp.o
[ 86%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/SimpleNestedRingTester.cpp.o
[ 86%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/SweeplineNestedRingTester.cpp.o
[ 86%] Building CXX object CMakeFiles/geos.dir/src/operation/valid/TopologyValidationError.cpp.o
[ 86%] Building CXX object CMakeFiles/geos.dir/src/planargraph/DirectedEdge.cpp.o
[ 86%] Building CXX object CMakeFiles/geos.dir/src/planargraph/DirectedEdgeStar.cpp.o
[ 88%] Building CXX object CMakeFiles/geos.dir/src/planargraph/Edge.cpp.o
[ 88%] Building CXX object CMakeFiles/geos.dir/src/planargraph/Node.cpp.o
[ 88%] Building CXX object CMakeFiles/geos.dir/src/planargraph/NodeMap.cpp.o
[ 88%] Building CXX object CMakeFiles/geos.dir/src/planargraph/PlanarGraph.cpp.o
[ 88%] Building CXX object CMakeFiles/geos.dir/src/planargraph/Subgraph.cpp.o
[ 90%] Building CXX object CMakeFiles/geos.dir/src/planargraph/algorithm/ConnectedSubgraphFinder.cpp.o
[ 90%] Building CXX object CMakeFiles/geos.dir/src/precision/CommonBits.cpp.o
[ 90%] Building CXX object CMakeFiles/geos.dir/src/precision/CommonBitsOp.cpp.o
[ 90%] Building CXX object CMakeFiles/geos.dir/src/precision/CommonBitsRemover.cpp.o
[ 90%] Building CXX object CMakeFiles/geos.dir/src/precision/EnhancedPrecisionOp.cpp.o
[ 91%] Building CXX object CMakeFiles/geos.dir/src/precision/GeometryPrecisionReducer.cpp.o
[ 91%] Building CXX object CMakeFiles/geos.dir/src/precision/MinimumClearance.cpp.o
[ 91%] Building CXX object CMakeFiles/geos.dir/src/precision/PrecisionReducerCoordinateOperation.cpp.o
[ 91%] Building CXX object CMakeFiles/geos.dir/src/precision/SimpleGeometryPrecisionReducer.cpp.o
[ 91%] Building CXX object CMakeFiles/geos.dir/src/simplify/DouglasPeuckerLineSimplifier.cpp.o
[ 93%] Building CXX object CMakeFiles/geos.dir/src/simplify/DouglasPeuckerSimplifier.cpp.o
[ 93%] Building CXX object CMakeFiles/geos.dir/src/simplify/LineSegmentIndex.cpp.o
[ 93%] Building CXX object CMakeFiles/geos.dir/src/simplify/TaggedLineSegment.cpp.o
[ 93%] Building CXX object CMakeFiles/geos.dir/src/simplify/TaggedLineString.cpp.o
[ 93%] Building CXX object CMakeFiles/geos.dir/src/simplify/TaggedLineStringSimplifier.cpp.o
[ 95%] Building CXX object CMakeFiles/geos.dir/src/simplify/TaggedLinesSimplifier.cpp.o
[ 95%] Building CXX object CMakeFiles/geos.dir/src/simplify/TopologyPreservingSimplifier.cpp.o
[ 95%] Building CXX object CMakeFiles/geos.dir/src/triangulate/DelaunayTriangulationBuilder.cpp.o
[ 95%] Building CXX object CMakeFiles/geos.dir/src/triangulate/IncrementalDelaunayTriangulator.cpp.o
[ 95%] Building CXX object CMakeFiles/geos.dir/src/triangulate/VoronoiDiagramBuilder.cpp.o
[ 96%] Building CXX object CMakeFiles/geos.dir/src/triangulate/quadedge/LastFoundQuadEdgeLocator.cpp.o
[ 96%] Building CXX object CMakeFiles/geos.dir/src/triangulate/quadedge/LocateFailureException.cpp.o
[ 96%] Building CXX object CMakeFiles/geos.dir/src/triangulate/quadedge/QuadEdge.cpp.o
[ 96%] Building CXX object CMakeFiles/geos.dir/src/triangulate/quadedge/QuadEdgeSubdivision.cpp.o
[ 96%] Building CXX object CMakeFiles/geos.dir/src/triangulate/quadedge/TrianglePredicate.cpp.o
[ 98%] Building CXX object CMakeFiles/geos.dir/src/triangulate/quadedge/Vertex.cpp.o
[ 98%] Building CXX object CMakeFiles/geos.dir/src/util/Assert.cpp.o
[ 98%] Building CXX object CMakeFiles/geos.dir/src/util/GeometricShapeFactory.cpp.o
[ 98%] Building CXX object CMakeFiles/geos.dir/src/util/Interrupt.cpp.o
[ 98%] Building CXX object CMakeFiles/geos.dir/src/util/Profiler.cpp.o
[100%] Building CXX object CMakeFiles/geos.dir/src/util/math.cpp.o
[100%] Linking CXX shared library lib/libgeos.so
[100%] Building CXX object CMakeFiles/geos_c.dir/capi/geos_c.cpp.o
[100%] Building CXX object CMakeFiles/geos_c.dir/capi/geos_ts_c.cpp.o
[100%] Linking CXX shared library lib/libgeos_c.so
mkdir -p lib
rm -f lib/lib{geos,geos_c}.so
cp -L /build/cockroach-v21.2.4/native/x86_64-unknown-linux-gnu/geos/lib/lib{geos,geos_c}.so lib
regenerating pkg/cli/zcgo_flags.go
regenerating pkg/cli/clisqlshell/zcgo_flags.go
regenerating pkg/server/status/zcgo_flags.go
regenerating pkg/ccl/gssapiccl/zcgo_flags.go
regenerating pkg/geo/geoproj/zcgo_flags.go
regenerating vendor/github.com/knz/go-libedit/unix/zcgo_flags.go
regenerating pkg/cli/zcgo_flags_x86_64_unknown_linux_gnu.go
regenerating pkg/cli/clisqlshell/zcgo_flags_x86_64_unknown_linux_gnu.go
regenerating pkg/server/status/zcgo_flags_x86_64_unknown_linux_gnu.go
regenerating pkg/ccl/gssapiccl/zcgo_flags_x86_64_unknown_linux_gnu.go
regenerating pkg/geo/geoproj/zcgo_flags_x86_64_unknown_linux_gnu.go
regenerating vendor/github.com/knz/go-libedit/unix/zcgo_flags_x86_64_unknown_linux_gnu.go
regenerating vendor/github.com/knz/go-libedit/unix/zcgo_flags_extra.go
go install -v protoc-gen-gogoroach
GOFLAGS= bin/prereqs ./pkg/cmd/protoc-gen-gogoroach > bin/protoc-gen-gogoroach.d.tmp
mv -f bin/protoc-gen-gogoroach.d.tmp bin/protoc-gen-gogoroach.d
GOBIN='/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/bin' GOFLAGS= go install -ldflags '-X github.com/cockroachdb/cockroach/pkg/build.typ=development -extldflags "" -X "github.com/cockroachdb/cockroach/pkg/build.tag=v21.2.4" -X "github.com/cockroachdb/cockroach/pkg/build.rev=0c8df44947208da2f6234d2736e8ab6d3b0937c0" -X "github.com/cockroachdb/cockroach/pkg/build.cgoTargetTriple=x86_64-unknown-linux-gnu" -X "github.com/cockroachdb/cockroach/pkg/build.channel=source-archive"  -X "github.com/cockroachdb/cockroach/pkg/build.utcTime=2022/01/15 23:09:23"' -v ./pkg/cmd/protoc-gen-gogoroach
github.com/gogo/protobuf/protoc-gen-gogo/generator/internal/remap
github.com/gogo/protobuf/protoc-gen-gogo/plugin
github.com/gogo/protobuf/vanity
github.com/gogo/protobuf/protoc-gen-gogo/generator
github.com/gogo/protobuf/plugin/testgen
github.com/gogo/protobuf/plugin/defaultcheck
github.com/gogo/protobuf/plugin/embedcheck
github.com/gogo/protobuf/plugin/enumstringer
github.com/gogo/protobuf/plugin/marshalto
github.com/gogo/protobuf/plugin/oneofcheck
github.com/gogo/protobuf/plugin/populate
github.com/gogo/protobuf/plugin/unmarshal
github.com/gogo/protobuf/protoc-gen-gogo/grpc
github.com/gogo/protobuf/plugin/compare
github.com/gogo/protobuf/plugin/description
github.com/gogo/protobuf/plugin/face
github.com/gogo/protobuf/plugin/gostring
github.com/gogo/protobuf/plugin/equal
github.com/gogo/protobuf/plugin/size
github.com/gogo/protobuf/plugin/stringer
github.com/gogo/protobuf/plugin/union
github.com/gogo/protobuf/vanity/command
github.com/cockroachdb/cockroach/pkg/cmd/protoc-gen-gogoroach
find ./pkg -name node_modules -prune -o -type f -name '*.pb.go' -exec rm {} +
set -e; for dir in ./pkg/acceptance/cluster/ ./pkg/blobs/blobspb/ ./pkg/build/ ./pkg/ccl/backupccl/ ./pkg/ccl/baseccl/ ./pkg/ccl/sqlproxyccl/tenant/ ./pkg/ccl/storageccl/engineccl/enginepbccl/ ./pkg/ccl/utilccl/licenseccl/ ./pkg/clusterversion/ ./pkg/config/ ./pkg/config/zonepb/ ./pkg/geo/geoindex/ ./pkg/geo/geopb/ ./pkg/gossip/ ./pkg/jobs/jobspb/ ./pkg/kv/kvnemesis/ ./pkg/kv/kvserver/ ./pkg/kv/kvserver/closedts/ctpb/ ./pkg/kv/kvserver/concurrency/lock/ ./pkg/kv/kvserver/kvserverpb/ ./pkg/kv/kvserver/liveness/livenesspb/ ./pkg/kv/kvserver/protectedts/ptpb/ ./pkg/kv/kvserver/protectedts/ptstorage/ ./pkg/kv/kvserver/readsummary/rspb/ ./pkg/roachpb/ ./pkg/rpc/ ./pkg/server/diagnostics/diagnosticspb/ ./pkg/server/serverpb/ ./pkg/server/status/statuspb/ ./pkg/sql/catalog/descpb/ ./pkg/sql/contentionpb/ ./pkg/sql/execinfrapb/ ./pkg/sql/inverted/ ./pkg/sql/pgwire/pgerror/ ./pkg/sql/schemachanger/scpb/ ./pkg/sql/sessiondatapb/ ./pkg/sql/sqlstats/persistedsqlstats/ ./pkg/sql/stats/ ./pkg/sql/types/ ./pkg/startupmigrations/leasemanager/ ./pkg/storage/enginepb/ ./pkg/testutils/grpcutils/ ./pkg/ts/catalog/ ./pkg/ts/tspb/ ./pkg/util/ ./pkg/util/duration/ ./pkg/util/hlc/ ./pkg/util/log/eventpb/ ./pkg/util/log/logpb/ ./pkg/util/metric/ ./pkg/util/optional/ ./pkg/util/protoutil/ ./pkg/util/timeutil/pgdate/ ./pkg/util/tracing/tracingpb/ ./pkg/util/tracing/tracingservicepb/; do \
  buf protoc -Ipkg -I./vendor/github.com/gogo/protobuf -I./vendor/go.etcd.io -I./vendor/github.com/prometheus/client_model -I./vendor/github.com/grpc-ecosystem/grpc-gateway/third_party/googleapis -I./vendor/github.com/cockroachdb/errors --gogoroach_out=Mgoogle/api/annotations.proto=google.golang.org/genproto/googleapis/api/annotations,Mgoogle/protobuf/timestamp.proto=github.com/gogo/protobuf/types,Mgoogle/protobuf/any.proto=github.com/gogo/protobuf/types,Mgoogle/protobuf/duration.proto=github.com/gogo/protobuf/types,plugins=grpc,import_prefix=github.com/cockroachdb/cockroach/pkg/:./pkg $dir/*.proto; \
done
mkdir /homeless-shelter: permission denied
make[1]: *** [Makefile:1264: bin/.go_protobuf_sources] Error 1
make[1]: Leaving directory '/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach'
make: *** [Makefile:6: buildoss] Error 2
builder for '/nix/store/3y7ca3k044jmy1pn00ry6f50ylx6fvjj-cockroach-21.2.4.drv' failed with exit code 2
error: build of '/nix/store/3y7ca3k044jmy1pn00ry6f50ylx6fvjj-cockroach-21.2.4.drv' failed

I thought I was getting different errors last night, but I just ran it 3 times and got this error each time.
