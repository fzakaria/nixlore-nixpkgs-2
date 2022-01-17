From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Mon, 17 Jan 2022 20:57:39 +0000
Message-ID: <152626.c1014880735@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1014880735
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Someone on IRC suggested running `HOME=$TMPDIR` which seems to have gotten around this homeless shelter issue. But now I am having an issue with some redacted markdown file?

unpacking 'https://github.com/nix-community/emacs-overlay/archive/master.tar.gz'...
these derivations will be built:
  /nix/store/zgabjf3hrgccqqy0vmisaprcsx9x2ipm-cockroach-21.2.4.drv
building '/nix/store/zgabjf3hrgccqqy0vmisaprcsx9x2ipm-cockroach-21.2.4.drv'...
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
which: no ccache in (/nix/store/7b83ibcsxmnp56xs8cvv08f1ywpn53rw-go-1.16.12/bin:/nix/store/pp60a4yd9bq1r09ijhnxyina31xwzmik-cmake-3.21.2/bin:/nix/store/aq0v28n1ka8m1ayg6wrpbjy00bb7fj3k-xz-5.2.5-bin/bin:/nix/store/xd1fp10xks3nsy3ly91xf64qp7av959v-which-2.21/bin:/nix/store/khilbv2w0ixj55clcpsjzpaq0l1bhh2j-autoconf-2.71/bin:/nix/store/f1n2zyq47sjn0qfhxvrdawyzlgk4sgax-patchelf-0.13/bin:/nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin:/nix/store/v819nrv8d33ns36gm4v9vqydq1v95axi-gcc-10.3.0/bin:/nix/store/dhj23pp1sld19shjslkzw3y9pr3qpi61-glibc-2.33-59-bin/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/gxd0gvw88wyl9bqjc03ypm5zs7qbaf74-binutils-wrapper-2.35.2/bin:/nix/store/8d30avp4xj1w8krq7zax1mlxgs28663y-binutils-2.35.2/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/r87rxnys39173q5nrlqq46vpa2203rmk-findutils-4.8.0/bin:/nix/store/xgqrjhz9sx8bllvayz18sql2dfd89q4g-diffutils-3.8/bin:/nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/bin:/nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin:/nix/store/3qmgmnz3msrk0cf0qgcyja0wzyfhpxc2-gawk-5.1.1/bin:/nix/store/xc1dbg8mc8hd6bq7zizxf5nyrljk8az0-gnutar-1.34/bin:/nix/store/1wads5y31dky89hxnn5zmiri3c72kdpc-gzip-1.11/bin:/nix/store/l8d7zz3ninmgg71738q485anfjh5yd6q-bzip2-1.0.6.0.2-bin/bin:/nix/store/ba439awj33pw4l4bj95k4dy58nx69b8v-gnumake-4.3/bin:/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin:/nix/store/22avws4xw0chqniqym3q0w4nhdcr0hh2-patch-2.7.6/bin:/nix/store/aq0v28n1ka8m1ayg6wrpbjy00bb7fj3k-xz-5.2.5-bin/bin)
Warning: 'ccache' not found, consider installing it for faster builds
which: no bazel in (/nix/store/7b83ibcsxmnp56xs8cvv08f1ywpn53rw-go-1.16.12/bin:/nix/store/pp60a4yd9bq1r09ijhnxyina31xwzmik-cmake-3.21.2/bin:/nix/store/aq0v28n1ka8m1ayg6wrpbjy00bb7fj3k-xz-5.2.5-bin/bin:/nix/store/xd1fp10xks3nsy3ly91xf64qp7av959v-which-2.21/bin:/nix/store/khilbv2w0ixj55clcpsjzpaq0l1bhh2j-autoconf-2.71/bin:/nix/store/f1n2zyq47sjn0qfhxvrdawyzlgk4sgax-patchelf-0.13/bin:/nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin:/nix/store/v819nrv8d33ns36gm4v9vqydq1v95axi-gcc-10.3.0/bin:/nix/store/dhj23pp1sld19shjslkzw3y9pr3qpi61-glibc-2.33-59-bin/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/gxd0gvw88wyl9bqjc03ypm5zs7qbaf74-binutils-wrapper-2.35.2/bin:/nix/store/8d30avp4xj1w8krq7zax1mlxgs28663y-binutils-2.35.2/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/r87rxnys39173q5nrlqq46vpa2203rmk-findutils-4.8.0/bin:/nix/store/xgqrjhz9sx8bllvayz18sql2dfd89q4g-diffutils-3.8/bin:/nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/bin:/nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin:/nix/store/3qmgmnz3msrk0cf0qgcyja0wzyfhpxc2-gawk-5.1.1/bin:/nix/store/xc1dbg8mc8hd6bq7zizxf5nyrljk8az0-gnutar-1.34/bin:/nix/store/1wads5y31dky89hxnn5zmiri3c72kdpc-gzip-1.11/bin:/nix/store/l8d7zz3ninmgg71738q485anfjh5yd6q-bzip2-1.0.6.0.2-bin/bin:/nix/store/ba439awj33pw4l4bj95k4dy58nx69b8v-gnumake-4.3/bin:/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin:/nix/store/22avws4xw0chqniqym3q0w4nhdcr0hh2-patch-2.7.6/bin:/nix/store/aq0v28n1ka8m1ayg6wrpbjy00bb7fj3k-xz-5.2.5-bin/bin)
Warning: 'bazel' not found (`brew install bazelisk` for macs)
bash: line 1: git: command not found
Detected change in build system. Rebooting make.
GOPATH set to /build/cockroach-v21.2.4
which: no ccache in (/nix/store/7b83ibcsxmnp56xs8cvv08f1ywpn53rw-go-1.16.12/bin:/nix/store/pp60a4yd9bq1r09ijhnxyina31xwzmik-cmake-3.21.2/bin:/nix/store/aq0v28n1ka8m1ayg6wrpbjy00bb7fj3k-xz-5.2.5-bin/bin:/nix/store/xd1fp10xks3nsy3ly91xf64qp7av959v-which-2.21/bin:/nix/store/khilbv2w0ixj55clcpsjzpaq0l1bhh2j-autoconf-2.71/bin:/nix/store/f1n2zyq47sjn0qfhxvrdawyzlgk4sgax-patchelf-0.13/bin:/nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin:/nix/store/v819nrv8d33ns36gm4v9vqydq1v95axi-gcc-10.3.0/bin:/nix/store/dhj23pp1sld19shjslkzw3y9pr3qpi61-glibc-2.33-59-bin/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/gxd0gvw88wyl9bqjc03ypm5zs7qbaf74-binutils-wrapper-2.35.2/bin:/nix/store/8d30avp4xj1w8krq7zax1mlxgs28663y-binutils-2.35.2/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/r87rxnys39173q5nrlqq46vpa2203rmk-findutils-4.8.0/bin:/nix/store/xgqrjhz9sx8bllvayz18sql2dfd89q4g-diffutils-3.8/bin:/nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/bin:/nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin:/nix/store/3qmgmnz3msrk0cf0qgcyja0wzyfhpxc2-gawk-5.1.1/bin:/nix/store/xc1dbg8mc8hd6bq7zizxf5nyrljk8az0-gnutar-1.34/bin:/nix/store/1wads5y31dky89hxnn5zmiri3c72kdpc-gzip-1.11/bin:/nix/store/l8d7zz3ninmgg71738q485anfjh5yd6q-bzip2-1.0.6.0.2-bin/bin:/nix/store/ba439awj33pw4l4bj95k4dy58nx69b8v-gnumake-4.3/bin:/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin:/nix/store/22avws4xw0chqniqym3q0w4nhdcr0hh2-patch-2.7.6/bin:/nix/store/aq0v28n1ka8m1ayg6wrpbjy00bb7fj3k-xz-5.2.5-bin/bin)
Warning: 'ccache' not found, consider installing it for faster builds
which: no bazel in (/nix/store/7b83ibcsxmnp56xs8cvv08f1ywpn53rw-go-1.16.12/bin:/nix/store/pp60a4yd9bq1r09ijhnxyina31xwzmik-cmake-3.21.2/bin:/nix/store/aq0v28n1ka8m1ayg6wrpbjy00bb7fj3k-xz-5.2.5-bin/bin:/nix/store/xd1fp10xks3nsy3ly91xf64qp7av959v-which-2.21/bin:/nix/store/khilbv2w0ixj55clcpsjzpaq0l1bhh2j-autoconf-2.71/bin:/nix/store/f1n2zyq47sjn0qfhxvrdawyzlgk4sgax-patchelf-0.13/bin:/nix/store/7wn7xx8faqirzkvh5iwj26b024jzg09p-gcc-wrapper-10.3.0/bin:/nix/store/v819nrv8d33ns36gm4v9vqydq1v95axi-gcc-10.3.0/bin:/nix/store/dhj23pp1sld19shjslkzw3y9pr3qpi61-glibc-2.33-59-bin/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/gxd0gvw88wyl9bqjc03ypm5zs7qbaf74-binutils-wrapper-2.35.2/bin:/nix/store/8d30avp4xj1w8krq7zax1mlxgs28663y-binutils-2.35.2/bin:/nix/store/abc8hz0v47jzsf048j1qx7m94bxfhpl7-coreutils-9.0/bin:/nix/store/r87rxnys39173q5nrlqq46vpa2203rmk-findutils-4.8.0/bin:/nix/store/xgqrjhz9sx8bllvayz18sql2dfd89q4g-diffutils-3.8/bin:/nix/store/aw3vgxn4fdrjqgmc94fr582hjhr2z3p3-gnused-4.8/bin:/nix/store/rvdb7057bmg3rasbqq8lzl10dffy3p31-gnugrep-3.7/bin:/nix/store/3qmgmnz3msrk0cf0qgcyja0wzyfhpxc2-gawk-5.1.1/bin:/nix/store/xc1dbg8mc8hd6bq7zizxf5nyrljk8az0-gnutar-1.34/bin:/nix/store/1wads5y31dky89hxnn5zmiri3c72kdpc-gzip-1.11/bin:/nix/store/l8d7zz3ninmgg71738q485anfjh5yd6q-bzip2-1.0.6.0.2-bin/bin:/nix/store/ba439awj33pw4l4bj95k4dy58nx69b8v-gnumake-4.3/bin:/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin:/nix/store/22avws4xw0chqniqym3q0w4nhdcr0hh2-patch-2.7.6/bin:/nix/store/aq0v28n1ka8m1ayg6wrpbjy00bb7fj3k-xz-5.2.5-bin/bin)
Warning: 'bazel' not found (`brew install bazelisk` for macs)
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
GOBIN='/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/bin' GOFLAGS= go install -ldflags '-X github.com/cockroachdb/cockroach/pkg/build.typ=development -extldflags "" -X "github.com/cockroachdb/cockroach/pkg/build.tag=v21.2.4" -X "github.com/cockroachdb/cockroach/pkg/build.rev=0c8df44947208da2f6234d2736e8ab6d3b0937c0" -X "github.com/cockroachdb/cockroach/pkg/build.cgoTargetTriple=x86_64-unknown-linux-gnu" -X "github.com/cockroachdb/cockroach/pkg/build.channel=source-archive"  -X "github.com/cockroachdb/cockroach/pkg/build.utcTime=2022/01/17 20:49:16"' -v ./pkg/cmd/uptodate
github.com/cockroachdb/errors/stdstrings
github.com/gogo/protobuf/sortkeys
github.com/kr/text
github.com/cockroachdb/redact/internal/rfmt/fmtsort
github.com/MichaelTJones/walk
github.com/cockroachdb/redact/interfaces
github.com/cockroachdb/redact/internal/fmtforward
github.com/pkg/errors
github.com/gogo/protobuf/proto
github.com/cockroachdb/logtags
github.com/kr/pretty
github.com/cockroachdb/redact/internal/markers
github.com/cockroachdb/redact/internal/redact
github.com/cockroachdb/redact/internal/escape
github.com/spf13/pflag
github.com/cockroachdb/sentry-go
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
github.com/cockroachdb/errors/hintdetail
github.com/cockroachdb/errors/telemetrykeys
github.com/cockroachdb/errors/withstack
github.com/cockroachdb/errors/safedetails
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
honnef.co/go/tools/deprecated
github.com/twitchtv/twirp/internal/contextkeys
github.com/cockroachdb/crlfmt/internal/parser
github.com/cockroachdb/gostdlib/go/printer
github.com/cockroachdb/gostdlib/x/tools/go/ast/astutil
github.com/cockroachdb/gostdlib/x/tools/internal/fastwalk
github.com/cockroachdb/gostdlib/x/tools/go/internal/packagesdriver
github.com/cockroachdb/gostdlib/x/tools/internal/span
github.com/cockroachdb/gostdlib/x/tools/internal/module
github.com/client9/misspell
github.com/cockroachdb/gostdlib/x/tools/internal/gopathwalk
github.com/cockroachdb/crlfmt/internal/render
github.com/cockroachdb/ttycolor
github.com/golang/mock/mockgen/model
golang.org/x/mod/internal/lazyregexp
golang.org/x/mod/module
github.com/cockroachdb/gostdlib/x/tools/go/packages
golang.org/x/tools/internal/typeparams
golang.org/x/tools/go/ast/astutil
golang.org/x/tools/internal/fastwalk
golang.org/x/mod/modfile
github.com/cockroachdb/stress
golang.org/x/tools/internal/gopathwalk
github.com/cockroachdb/gostdlib/go/format
github.com/cockroachdb/gostdlib/cmd/gofmt
github.com/mattn/go-zglob/fastwalk
github.com/go-openapi/analysis/internal
github.com/cockroachdb/gostdlib/x/tools/internal/imports
golang.org/x/tools/internal/imports
github.com/josharian/intern
github.com/mattn/go-zglob
github.com/mailru/easyjson/jlexer
github.com/goware/modvendor
github.com/mailru/easyjson/buffer
gopkg.in/yaml.v2
github.com/client9/misspell/cmd/misspell
github.com/mailru/easyjson/jwriter
github.com/PuerkitoBio/urlesc
golang.org/x/text/transform
golang.org/x/text/unicode/bidi
golang.org/x/text/unicode/norm
golang.org/x/text/width
github.com/asaskevich/govalidator
github.com/go-openapi/errors
golang.org/x/text/secure/bidirule
github.com/cockroachdb/gostdlib/x/tools/imports
github.com/cockroachdb/gostdlib/x/tools/cmd/goimports
github.com/cockroachdb/crlfmt
golang.org/x/tools/imports
github.com/mitchellh/mapstructure
github.com/golang/mock/mockgen
go.mongodb.org/mongo-driver/bson/primitive
github.com/go-openapi/swag
golang.org/x/net/idna
github.com/go-stack/stack
github.com/go-openapi/runtime/logger
go.mongodb.org/mongo-driver/x/bsonx/bsoncore
github.com/go-openapi/runtime/middleware/denco
github.com/PuerkitoBio/purell
github.com/go-openapi/runtime/middleware/header
github.com/go-openapi/jsonpointer
github.com/go-openapi/loads/fmts
github.com/go-openapi/inflect
golang.org/x/sys/unix
github.com/hashicorp/hcl/hcl/strconv
github.com/go-openapi/jsonreference
github.com/magiconair/properties
github.com/hashicorp/hcl/hcl/token
github.com/go-openapi/spec
github.com/hashicorp/hcl/hcl/ast
github.com/hashicorp/hcl/hcl/scanner
go.mongodb.org/mongo-driver/bson/bsonrw
github.com/hashicorp/hcl/json/token
github.com/hashicorp/hcl/hcl/parser
github.com/hashicorp/hcl/json/scanner
github.com/pelletier/go-toml
github.com/hashicorp/hcl/json/parser
github.com/spf13/afero/mem
github.com/hashicorp/hcl/hcl/printer
github.com/hashicorp/hcl
github.com/spf13/afero
github.com/spf13/cast
github.com/spf13/jwalterweatherman
github.com/fsnotify/fsnotify
github.com/subosito/gotenv
gopkg.in/ini.v1
github.com/jessevdk/go-flags
github.com/felixge/httpsnoop
github.com/toqueteos/webbrowser
github.com/go-swagger/go-swagger/cmd/swagger/commands/diff
go.mongodb.org/mongo-driver/bson/bsoncodec
github.com/go-swagger/go-swagger/codescan
github.com/go-swagger/go-swagger/cmd/swagger/commands/initcmd
github.com/gorilla/handlers
github.com/golang/glog
google.golang.org/protobuf/internal/detrand
google.golang.org/protobuf/internal/pragma
google.golang.org/protobuf/internal/errors
google.golang.org/protobuf/internal/version
github.com/spf13/viper
google.golang.org/protobuf/encoding/protowire
github.com/ghodss/yaml
github.com/grpc-ecosystem/grpc-gateway/utilities
github.com/kevinburke/go-bindata
google.golang.org/protobuf/reflect/protoreflect
github.com/kisielk/errcheck/errcheck
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/httprule
golang.org/x/tools/cover
go.mongodb.org/mongo-driver/bson
github.com/mattn/goveralls
github.com/mibk/dupl/suffixtree
github.com/kisielk/errcheck
github.com/kevinburke/go-bindata/go-bindata
github.com/mmatczuk/go_generics/globals
github.com/mibk/dupl/syntax
github.com/Masterminds/goutils
google.golang.org/protobuf/internal/encoding/messageset
google.golang.org/protobuf/internal/strs
google.golang.org/protobuf/internal/genid
google.golang.org/protobuf/internal/order
google.golang.org/protobuf/reflect/protoregistry
google.golang.org/protobuf/internal/encoding/text
google.golang.org/protobuf/runtime/protoiface
github.com/go-openapi/strfmt
google.golang.org/protobuf/internal/descfmt
google.golang.org/protobuf/internal/descopts
google.golang.org/protobuf/internal/encoding/json
google.golang.org/protobuf/proto
github.com/mibk/dupl/syntax/golang
github.com/mibk/dupl/output
google.golang.org/protobuf/internal/encoding/defval
github.com/mmatczuk/go_generics/cmd/go_generics
github.com/Masterminds/semver
github.com/google/uuid
github.com/huandu/xstrings
github.com/imdario/mergo
google.golang.org/protobuf/encoding/prototext
google.golang.org/protobuf/internal/filedesc
github.com/mibk/dupl/job
github.com/mibk/dupl
github.com/mitchellh/reflectwalk
github.com/go-openapi/analysis
github.com/go-openapi/runtime
golang.org/x/crypto/pbkdf2
github.com/mitchellh/copystructure
golang.org/x/crypto/scrypt
github.com/mwitkow/go-proto-validators
github.com/wadey/gocovmerge
github.com/Masterminds/sprig
golang.org/x/lint
golang.org/x/perf/internal/stats
github.com/go-openapi/runtime/security
golang.org/x/perf/storage/benchfmt
golang.org/x/tools/cmd/goyacc
golang.org/x/tools/cmd/stringer
github.com/go-openapi/loads
golang.org/x/perf/benchstat
golang.org/x/lint/golint
google.golang.org/protobuf/internal/encoding/tag
google.golang.org/protobuf/encoding/protojson
github.com/go-openapi/runtime/middleware/untyped
github.com/go-openapi/validate
golang.org/x/perf/cmd/benchstat
google.golang.org/protobuf/internal/impl
golang.org/x/tools/internal/lsp/fuzzy
golang.org/x/tools/internal/analysisinternal
golang.org/x/tools/go/analysis
golang.org/x/tools/go/ast/inspector
golang.org/x/tools/internal/span
golang.org/x/tools/go/types/objectpath
github.com/BurntSushi/toml
golang.org/x/tools/go/analysis/passes/inspect
golang.org/x/tools/go/analysis/internal/analysisflags
golang.org/x/tools/go/analysis/internal/facts
golang.org/x/tools/go/types/typeutil
golang.org/x/tools/go/analysis/passes/shadow
honnef.co/go/tools/internal/robustio
honnef.co/go/tools/loader
honnef.co/go/tools/internal/renameio
golang.org/x/tools/go/analysis/internal/checker
github.com/go-openapi/runtime/middleware
github.com/go-swagger/go-swagger/generator
golang.org/x/tools/go/analysis/unitchecker
honnef.co/go/tools/ir
honnef.co/go/tools/internal/cache
golang.org/x/tools/go/buildutil
honnef.co/go/tools/version
honnef.co/go/tools/config
golang.org/x/tools/go/analysis/singlechecker
honnef.co/go/tools/go/types/typeutil
golang.org/x/tools/go/internal/cgo
golang.org/x/tools/go/analysis/passes/shadow/cmd/shadow
honnef.co/go/tools/printf
github.com/twitchtv/twirp
github.com/twitchtv/twirp/ctxsetters
golang.org/x/net/internal/timeseries
golang.org/x/tools/go/loader
google.golang.org/grpc/backoff
google.golang.org/grpc/internal/grpclog
google.golang.org/grpc/grpclog
golang.org/x/net/trace
google.golang.org/grpc/attributes
google.golang.org/grpc/serviceconfig
google.golang.org/grpc/connectivity
google.golang.org/grpc/internal/credentials
google.golang.org/grpc/metadata
google.golang.org/grpc/internal/grpcrand
google.golang.org/grpc/codes
google.golang.org/grpc/encoding
google.golang.org/grpc/internal/backoff
google.golang.org/grpc/internal/balancerload
google.golang.org/grpc/internal/buffer
google.golang.org/grpc/internal/envconfig
google.golang.org/grpc/internal/grpcsync
golang.org/x/net/http/httpguts
golang.org/x/net/http2/hpack
google.golang.org/grpc/internal/syscall
google.golang.org/grpc/keepalive
google.golang.org/grpc/stats
google.golang.org/grpc/tap
google.golang.org/protobuf/internal/filetype
github.com/bufbuild/buf/internal/pkg/rpc
github.com/bufbuild/buf/internal/pkg/rpc/rpcheader
go.opencensus.io/resource
go.opencensus.io/tag
go.opencensus.io/internal/tagencoding
golang.org/x/net/http2
go.opencensus.io/metric/metricdata
github.com/golang/groupcache/lru
google.golang.org/protobuf/runtime/protoimpl
go.opencensus.io
go.opencensus.io/metric/metricproducer
go.opencensus.io/stats/internal
go.opencensus.io/internal
go.opencensus.io/trace/internal
go.opencensus.io/stats
go.opencensus.io/trace/tracestate
google.golang.org/protobuf/types/descriptorpb
google.golang.org/protobuf/types/known/durationpb
google.golang.org/protobuf/types/known/timestamppb
google.golang.org/protobuf/types/known/anypb
github.com/golang/protobuf/ptypes/duration
go.opencensus.io/stats/view
go.opencensus.io/trace
github.com/golang/protobuf/ptypes/timestamp
github.com/bufbuild/buf/internal/gen/proto/go/buf/alpha/module/v1alpha1
github.com/golang/protobuf/ptypes/any
github.com/go-swagger/go-swagger/cmd/swagger/commands/generate
google.golang.org/genproto/googleapis/rpc/status
go.uber.org/atomic
go.uber.org/zap/buffer
google.golang.org/protobuf/reflect/protodesc
google.golang.org/protobuf/types/pluginpb
github.com/golang/protobuf/protoc-gen-go/descriptor
google.golang.org/genproto/googleapis/api/annotations
github.com/go-swagger/go-swagger/cmd/swagger/commands
honnef.co/go/tools/functions
honnef.co/go/tools/internal/passes/buildir
github.com/golang/protobuf/protoc-gen-go/plugin
honnef.co/go/tools/ir/irutil
github.com/bufbuild/buf/internal/gen/proto/go/buf/alpha/api/v1alpha1
honnef.co/go/tools/facts
go.opencensus.io/trace/propagation
github.com/go-swagger/go-swagger/cmd/swagger
go.uber.org/multierr
github.com/pseudomuto/protoc-gen-doc/extensions/google_api_http
go.uber.org/zap/internal/bufferpool
go.uber.org/zap/internal/color
go.uber.org/zap/internal/exit
github.com/bufbuild/buf/internal/pkg/ioextended
go.opencensus.io/plugin/ochttp/propagation/b3
github.com/bufbuild/buf/internal/pkg/rpc/rpchttp
go.uber.org/zap/zapcore
github.com/bufbuild/buf/internal/pkg/rpc/rpctwirp
honnef.co/go/tools/lint
github.com/bufbuild/buf/internal/pkg/stringutil
github.com/golang/protobuf/proto
go.opencensus.io/plugin/ochttp
github.com/bufbuild/buf/internal/pkg/transport/twirp/twirpclient
github.com/bufbuild/buf/internal/pkg/normalpath
github.com/bufbuild/buf/internal/pkg/diff
github.com/bufbuild/buf/internal/pkg/thread
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule/internal
gopkg.in/yaml.v3
github.com/bufbuild/buf/internal/pkg/protodescriptor
honnef.co/go/tools/lint/lintutil/format
honnef.co/go/tools/code
honnef.co/go/tools/lint/lintutil
honnef.co/go/tools/report
honnef.co/go/tools/pattern
honnef.co/go/tools/unused
github.com/grpc-ecosystem/grpc-gateway/codegenerator
github.com/golang/protobuf/jsonpb
github.com/pseudomuto/protokit
github.com/envoyproxy/protoc-gen-validate/validate
github.com/pseudomuto/protoc-gen-doc/extensions/validator_field
google.golang.org/grpc/credentials
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/descriptor
google.golang.org/grpc/resolver
github.com/pseudomuto/protoc-gen-doc
google.golang.org/grpc/internal
github.com/pseudomuto/protoc-gen-doc/extensions/envoyproxy_validate
google.golang.org/grpc/encoding/proto
google.golang.org/grpc/balancer
github.com/golang/protobuf/ptypes
google.golang.org/grpc/binarylog/grpc_binarylog_v1
google.golang.org/grpc/balancer/base
github.com/pseudomuto/protoc-gen-doc/extensions/lyft_validate
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/generator
google.golang.org/grpc/internal/grpcutil
google.golang.org/grpc/internal/status
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway/internal/gengateway
google.golang.org/grpc/balancer/roundrobin
honnef.co/go/tools/edit
github.com/pseudomuto/protoc-gen-doc/cmd/protoc-gen-doc
honnef.co/go/tools/lint/lintdsl
google.golang.org/grpc/internal/channelz
google.golang.org/grpc/internal/serviceconfig
google.golang.org/grpc/internal/resolver
google.golang.org/grpc/status
google.golang.org/grpc/balancer/grpclb/state
honnef.co/go/tools/internal/sharedcheck
github.com/grpc-ecosystem/grpc-gateway/protoc-gen-grpc-gateway
honnef.co/go/tools/stylecheck
google.golang.org/grpc/internal/binarylog
google.golang.org/grpc/internal/resolver/dns
honnef.co/go/tools/simple
honnef.co/go/tools/staticcheck
google.golang.org/grpc/internal/resolver/passthrough
google.golang.org/grpc/internal/transport/networktype
google.golang.org/grpc/internal/metadata
google.golang.org/grpc/peer
go.opencensus.io/plugin/ocgrpc
go.uber.org/zap
google.golang.org/grpc/internal/resolver/unix
google.golang.org/grpc/internal/transport
github.com/bufbuild/buf/internal/pkg/observability
github.com/bufbuild/buf/internal/buf/bufcore/internal/bufcorevalidate
github.com/bufbuild/buf/internal/pkg/storage/storageutil
github.com/bufbuild/buf/internal/pkg/transport/http/httpclient
github.com/bufbuild/buf/internal/pkg/storage
github.com/bufbuild/buf/internal/pkg/encoding
github.com/bufbuild/buf/internal/pkg/netextended
github.com/bufbuild/buf/internal/pkg/prototime
github.com/gofrs/uuid
github.com/bufbuild/buf/internal/pkg/interrupt
github.com/bufbuild/buf/internal/pkg/app
github.com/bufbuild/buf/internal/buf/bufcore
github.com/bufbuild/buf/internal/pkg/storage/storagemem
github.com/bufbuild/buf/internal/pkg/netconfig
github.com/bufbuild/buf/internal/pkg/uuidutil
github.com/bufbuild/buf/internal/pkg/app/appname
github.com/bufbuild/buf/internal/buf/bufanalysis
github.com/bufbuild/buf/internal/buf/bufcheck
github.com/bufbuild/buf/internal/pkg/protosource
github.com/bufbuild/buf/internal/pkg/cert/certclient
github.com/bufbuild/buf/internal/pkg/protoversion
honnef.co/go/tools/cmd/staticcheck
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule
github.com/bufbuild/buf/internal/gen/proto/go/buf/alpha/image/v1
github.com/bufbuild/buf/internal/buf/bufapp
github.com/bufbuild/buf/internal/pkg/osextended
github.com/bufbuild/buf/internal/gen/data/datawkt
github.com/bufbuild/buf/internal/pkg/filepathextended
google.golang.org/protobuf/types/known/emptypb
github.com/bufbuild/buf/internal/pkg/storage/storageos
google.golang.org/grpc
google.golang.org/protobuf/types/known/structpb
github.com/golang/protobuf/ptypes/empty
google.golang.org/protobuf/types/known/wrapperspb
github.com/jhump/protoreflect/internal
github.com/golang/protobuf/ptypes/wrappers
github.com/bufbuild/buf/internal/buf/bufcore/bufimage
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule/bufmodulebuild
github.com/golang/protobuf/ptypes/struct
github.com/jhump/protoreflect/internal/codec
github.com/bufbuild/buf/internal/buf/bufcheck/internal
github.com/jhump/protoreflect/desc/protoparse/ast
google.golang.org/protobuf/types/known/sourcecontextpb
github.com/bufbuild/buf/internal/buf/bufcore/bufimage/bufimageutil
github.com/jhump/protoreflect/desc/internal
google.golang.org/protobuf/types/known/typepb
google.golang.org/protobuf/types/known/fieldmaskpb
google.golang.org/genproto/protobuf/source_context
github.com/bufbuild/buf/internal/buf/bufcheck/bufbreaking/internal/bufbreakingcheck
github.com/bufbuild/buf/internal/buf/bufcheck/buflint/internal/buflintcheck
github.com/jhump/protoreflect/desc
google.golang.org/genproto/protobuf/field_mask
google.golang.org/protobuf/types/known/apipb
google.golang.org/genproto/protobuf/ptype
github.com/gofrs/flock
google.golang.org/genproto/protobuf/api
github.com/bufbuild/buf/internal/pkg/tmp
github.com/bufbuild/buf/internal/buf/bufcheck/bufbreaking/internal/bufbreakingbuild
github.com/bufbuild/buf/internal/pkg/filelock
github.com/bufbuild/buf/internal/buf/bufcheck/buflint/internal/buflintbuild
github.com/bufbuild/buf/internal/pkg/git
github.com/bufbuild/buf/internal/buf/bufcheck/bufbreaking/internal/bufbreakingv1beta1
github.com/bgentry/go-netrc/netrc
github.com/bufbuild/buf/internal/buf/bufcheck/buflint/internal/buflintv1beta1
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule/bufmodulecache
github.com/bufbuild/buf/internal/pkg/rpc/rpcgrpc
github.com/bufbuild/buf/internal/gen/proto/go/buf/alpha/registry/v1alpha1
github.com/bufbuild/buf/internal/buf/bufcheck/bufbreaking
github.com/jhump/protoreflect/codec
github.com/bufbuild/buf/internal/buf/bufcheck/buflint
github.com/bufbuild/buf/internal/pkg/transport/grpc/grpcclient
github.com/klauspost/compress/flate
github.com/golang/snappy
github.com/bufbuild/buf/internal/pkg/netrc
github.com/klauspost/compress/fse
github.com/bufbuild/buf/internal/buf/bufconfig
github.com/bufbuild/buf/internal/pkg/httpauth
github.com/klauspost/compress/zstd/internal/xxhash
google.golang.org/protobuf/types/dynamicpb
github.com/bufbuild/buf/internal/buf/buftransport
github.com/jhump/protoreflect/dynamic
github.com/bufbuild/buf/internal/buf/bufwork
github.com/spf13/cobra
github.com/klauspost/compress/huff0
github.com/bufbuild/buf/internal/pkg/zaputil
github.com/bufbuild/buf/internal/pkg/observability/observabilityzap
github.com/pkg/profile
github.com/bufbuild/buf/internal/pkg/app/applog
github.com/bufbuild/buf/internal/pkg/rpc/rpcauth
github.com/bufbuild/buf/internal/pkg/protoencoding
github.com/bufbuild/buf/internal/pkg/app/appflag
github.com/klauspost/compress/zip
github.com/klauspost/pgzip
github.com/bufbuild/buf/internal/pkg/app/appcmd
github.com/bufbuild/buf/internal/buf/bufcore/bufimage/bufimagemodify
github.com/klauspost/compress/zstd
github.com/bufbuild/buf/internal/pkg/app/appproto
github.com/bufbuild/buf/internal/buf/cmd/buf/command/config/internal
github.com/bufbuild/buf/internal/buf/cmd/buf/command/config/configlsbreakingrules
github.com/bufbuild/buf/internal/buf/cmd/buf/command/config/configlslintrules
github.com/bufbuild/buf/internal/pkg/app/appproto/appprotoexec
github.com/bufbuild/buf/internal/pkg/storage/storagearchive
github.com/bufbuild/buf/internal/pkg/app/appproto/appprotoos
github.com/jhump/protoreflect/desc/protoparse
github.com/bufbuild/buf/internal/buf/bufgen
github.com/bufbuild/buf/internal/buf/buffetch/internal
github.com/bufbuild/buf/internal/buf/buffetch
github.com/bufbuild/buf/internal/buf/bufcore/bufmodule/bufmoduleprotoparse
github.com/bufbuild/buf/internal/buf/bufcore/bufimage/bufimagebuild
github.com/bufbuild/buf/internal/buf/bufwire
github.com/bufbuild/buf/internal/gen/proto/api/buf/alpha/registry/v1alpha1/registryv1alpha1api
github.com/bufbuild/buf/internal/gen/proto/apiclient/buf/alpha/registry/v1alpha1/registryv1alpha1apiclient
github.com/bufbuild/buf/internal/buf/bufapimodule
github.com/bufbuild/buf/internal/buf/bufprint
github.com/bufbuild/buf/internal/gen/proto/apiclienttwirp/buf/alpha/registry/v1alpha1/registryv1alpha1apiclienttwirp
github.com/bufbuild/buf/internal/gen/proto/apiclientgrpc/buf/alpha/registry/v1alpha1/registryv1alpha1apiclientgrpc
github.com/bufbuild/buf/internal/buf/bufapiclient
github.com/bufbuild/buf/internal/buf/bufcli
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/mod/modexport
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/mod/modupdate
github.com/bufbuild/buf/internal/buf/cmd/buf/command/beta/mod/modinit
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
GOBIN='/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/bin' GOFLAGS= go install -ldflags '-X github.com/cockroachdb/cockroach/pkg/build.typ=development -extldflags "" -X "github.com/cockroachdb/cockroach/pkg/build.tag=v21.2.4" -X "github.com/cockroachdb/cockroach/pkg/build.rev=0c8df44947208da2f6234d2736e8ab6d3b0937c0" -X "github.com/cockroachdb/cockroach/pkg/build.cgoTargetTriple=x86_64-unknown-linux-gnu" -X "github.com/cockroachdb/cockroach/pkg/build.channel=source-archive"  -X "github.com/cockroachdb/cockroach/pkg/build.utcTime=2022/01/17 20:53:15"' -v ./pkg/cmd/protoc-gen-gogoroach
github.com/gogo/protobuf/protoc-gen-gogo/generator/internal/remap
github.com/gogo/protobuf/protoc-gen-gogo/plugin
github.com/gogo/protobuf/vanity
github.com/gogo/protobuf/protoc-gen-gogo/generator
github.com/gogo/protobuf/plugin/testgen
github.com/gogo/protobuf/plugin/defaultcheck
github.com/gogo/protobuf/plugin/embedcheck
github.com/gogo/protobuf/plugin/enumstringer
github.com/gogo/protobuf/plugin/marshalto
github.com/gogo/protobuf/plugin/populate
github.com/gogo/protobuf/plugin/unmarshal
github.com/gogo/protobuf/plugin/oneofcheck
github.com/gogo/protobuf/protoc-gen-gogo/grpc
github.com/gogo/protobuf/plugin/description
github.com/gogo/protobuf/plugin/face
github.com/gogo/protobuf/plugin/equal
github.com/gogo/protobuf/plugin/compare
github.com/gogo/protobuf/plugin/gostring
github.com/gogo/protobuf/plugin/size
github.com/gogo/protobuf/plugin/stringer
github.com/gogo/protobuf/plugin/union
github.com/gogo/protobuf/vanity/command
github.com/cockroachdb/cockroach/pkg/cmd/protoc-gen-gogoroach
find ./pkg -name node_modules -prune -o -type f -name '*.pb.go' -exec rm {} +
set -e; for dir in ./pkg/acceptance/cluster/ ./pkg/blobs/blobspb/ ./pkg/build/ ./pkg/ccl/backupccl/ ./pkg/ccl/baseccl/ ./pkg/ccl/sqlproxyccl/tenant/ ./pkg/ccl/storageccl/engineccl/enginepbccl/ ./pkg/ccl/utilccl/licenseccl/ ./pkg/clusterversion/ ./pkg/config/ ./pkg/config/zonepb/ ./pkg/geo/geoindex/ ./pkg/geo/geopb/ ./pkg/gossip/ ./pkg/jobs/jobspb/ ./pkg/kv/kvnemesis/ ./pkg/kv/kvserver/ ./pkg/kv/kvserver/closedts/ctpb/ ./pkg/kv/kvserver/concurrency/lock/ ./pkg/kv/kvserver/kvserverpb/ ./pkg/kv/kvserver/liveness/livenesspb/ ./pkg/kv/kvserver/protectedts/ptpb/ ./pkg/kv/kvserver/protectedts/ptstorage/ ./pkg/kv/kvserver/readsummary/rspb/ ./pkg/roachpb/ ./pkg/rpc/ ./pkg/server/diagnostics/diagnosticspb/ ./pkg/server/serverpb/ ./pkg/server/status/statuspb/ ./pkg/sql/catalog/descpb/ ./pkg/sql/contentionpb/ ./pkg/sql/execinfrapb/ ./pkg/sql/inverted/ ./pkg/sql/pgwire/pgerror/ ./pkg/sql/schemachanger/scpb/ ./pkg/sql/sessiondatapb/ ./pkg/sql/sqlstats/persistedsqlstats/ ./pkg/sql/stats/ ./pkg/sql/types/ ./pkg/startupmigrations/leasemanager/ ./pkg/storage/enginepb/ ./pkg/testutils/grpcutils/ ./pkg/ts/catalog/ ./pkg/ts/tspb/ ./pkg/util/ ./pkg/util/duration/ ./pkg/util/hlc/ ./pkg/util/log/eventpb/ ./pkg/util/log/logpb/ ./pkg/util/metric/ ./pkg/util/optional/ ./pkg/util/protoutil/ ./pkg/util/timeutil/pgdate/ ./pkg/util/tracing/tracingpb/ ./pkg/util/tracing/tracingservicepb/; do \
  buf protoc -Ipkg -I./vendor/github.com/gogo/protobuf -I./vendor/go.etcd.io -I./vendor/github.com/prometheus/client_model -I./vendor/github.com/grpc-ecosystem/grpc-gateway/third_party/googleapis -I./vendor/github.com/cockroachdb/errors --gogoroach_out=Mgoogle/api/annotations.proto=google.golang.org/genproto/googleapis/api/annotations,Mgoogle/protobuf/timestamp.proto=github.com/gogo/protobuf/types,Mgoogle/protobuf/any.proto=github.com/gogo/protobuf/types,Mgoogle/protobuf/duration.proto=github.com/gogo/protobuf/types,plugins=grpc,import_prefix=github.com/cockroachdb/cockroach/pkg/:./pkg $dir/*.proto; \
done
gofmt -s -w ./pkg/acceptance/cluster/testconfig.pb.go ./pkg/blobs/blobspb/blobs.pb.go ./pkg/build/info.pb.go ./pkg/ccl/backupccl/backup.pb.go ./pkg/ccl/baseccl/encryption_options.pb.go ./pkg/ccl/sqlproxyccl/tenant/directory.pb.go ./pkg/ccl/storageccl/engineccl/enginepbccl/key_registry.pb.go ./pkg/ccl/storageccl/engineccl/enginepbccl/stats.pb.go ./pkg/ccl/utilccl/licenseccl/license.pb.go ./pkg/clusterversion/cluster_version.pb.go ./pkg/config/system.pb.go ./pkg/config/zonepb/zone.pb.go ./pkg/geo/geoindex/config.pb.go ./pkg/geo/geopb/geopb.pb.go ./pkg/gossip/gossip.pb.go ./pkg/jobs/jobspb/jobs.pb.go ./pkg/jobs/jobspb/schedule.pb.go ./pkg/kv/kvnemesis/operations.pb.go ./pkg/kv/kvserver/api.pb.go ./pkg/kv/kvserver/closedts/ctpb/service.pb.go ./pkg/kv/kvserver/concurrency/lock/locking.pb.go ./pkg/kv/kvserver/kvserverpb/lease_status.pb.go ./pkg/kv/kvserver/kvserverpb/log.pb.go ./pkg/kv/kvserver/kvserverpb/proposer_kv.pb.go ./pkg/kv/kvserver/kvserverpb/state.pb.go ./pkg/kv/kvserver/liveness/livenesspb/liveness.pb.go ./pkg/kv/kvserver/protectedts/ptpb/protectedts.pb.go ./pkg/kv/kvserver/protectedts/ptstorage/storage.pb.go ./pkg/kv/kvserver/raft.pb.go ./pkg/kv/kvserver/readsummary/rspb/summary.pb.go ./pkg/kv/kvserver/storage_services.pb.go ./pkg/roachpb/api.pb.go ./pkg/roachpb/app_stats.pb.go ./pkg/roachpb/data.pb.go ./pkg/roachpb/errors.pb.go ./pkg/roachpb/index_usage_stats.pb.go ./pkg/roachpb/internal.pb.go ./pkg/roachpb/internal_raft.pb.go ./pkg/roachpb/io-formats.pb.go ./pkg/roachpb/metadata.pb.go ./pkg/roachpb/span_config.pb.go ./pkg/rpc/heartbeat.pb.go ./pkg/server/diagnostics/diagnosticspb/diagnostics.pb.go ./pkg/server/serverpb/admin.pb.go ./pkg/server/serverpb/authentication.pb.go ./pkg/server/serverpb/init.pb.go ./pkg/server/serverpb/migration.pb.go ./pkg/server/serverpb/status.pb.go ./pkg/server/status/statuspb/status.pb.go ./pkg/sql/catalog/descpb/encoded_datum.pb.go ./pkg/sql/catalog/descpb/join_type.pb.go ./pkg/sql/catalog/descpb/locking.pb.go ./pkg/sql/catalog/descpb/privilege.pb.go ./pkg/sql/catalog/descpb/structured.pb.go ./pkg/sql/catalog/descpb/tenant.pb.go ./pkg/sql/contentionpb/contention.pb.go ./pkg/sql/execinfrapb/api.pb.go ./pkg/sql/execinfrapb/component_stats.pb.go ./pkg/sql/execinfrapb/data.pb.go ./pkg/sql/execinfrapb/processors.pb.go ./pkg/sql/execinfrapb/processors_base.pb.go ./pkg/sql/execinfrapb/processors_bulk_io.pb.go ./pkg/sql/execinfrapb/processors_changefeeds.pb.go ./pkg/sql/execinfrapb/processors_sql.pb.go ./pkg/sql/execinfrapb/processors_table_stats.pb.go ./pkg/sql/inverted/span_expression.pb.go ./pkg/sql/pgwire/pgerror/errors.pb.go ./pkg/sql/schemachanger/scpb/scpb.pb.go ./pkg/sql/sessiondatapb/local_only_session_data.pb.go ./pkg/sql/sessiondatapb/session_data.pb.go ./pkg/sql/sessiondatapb/session_migration.pb.go ./pkg/sql/sqlstats/persistedsqlstats/sql_stats_compact.pb.go ./pkg/sql/stats/histogram.pb.go ./pkg/sql/stats/table_statistic.pb.go ./pkg/sql/types/types.pb.go ./pkg/startupmigrations/leasemanager/lease.pb.go ./pkg/storage/enginepb/engine.pb.go ./pkg/storage/enginepb/file_registry.pb.go ./pkg/storage/enginepb/mvcc.pb.go ./pkg/storage/enginepb/mvcc3.pb.go ./pkg/storage/enginepb/rocksdb.pb.go ./pkg/testutils/grpcutils/testservice.pb.go ./pkg/ts/catalog/chart_catalog.pb.go ./pkg/ts/tspb/timeseries.pb.go ./pkg/util/duration/duration.pb.go ./pkg/util/hlc/legacy_timestamp.pb.go ./pkg/util/hlc/timestamp.pb.go ./pkg/util/log/eventpb/cluster_events.pb.go ./pkg/util/log/eventpb/ddl_events.pb.go ./pkg/util/log/eventpb/events.pb.go ./pkg/util/log/eventpb/health_events.pb.go ./pkg/util/log/eventpb/job_events.pb.go ./pkg/util/log/eventpb/misc_sql_events.pb.go ./pkg/util/log/eventpb/privilege_events.pb.go ./pkg/util/log/eventpb/role_events.pb.go ./pkg/util/log/eventpb/session_events.pb.go ./pkg/util/log/eventpb/sql_audit_events.pb.go ./pkg/util/log/eventpb/telemetry.pb.go ./pkg/util/log/eventpb/zone_events.pb.go ./pkg/util/log/logpb/log.pb.go ./pkg/util/metric/metric.pb.go ./pkg/util/optional/optional.pb.go ./pkg/util/protoutil/clone.pb.go ./pkg/util/timeutil/pgdate/pgdate.pb.go ./pkg/util/tracing/tracingpb/recorded_span.pb.go ./pkg/util/tracing/tracingservicepb/tracing_service.pb.go ./pkg/util/unresolved_addr.pb.go
touch bin/.go_protobuf_sources
find ./pkg -name node_modules -prune -o -type f -name '*.pb.gw.go' -exec rm {} +
buf protoc -Ipkg -I./vendor/github.com/gogo/protobuf -I./vendor/github.com/cockroachdb/errors -I./vendor/go.etcd.io -I./vendor/github.com/prometheus/client_model -I./vendor/github.com/grpc-ecosystem/grpc-gateway/third_party/googleapis --grpc-gateway_out=logtostderr=true,request_context=true:./pkg ./pkg/server/serverpb/admin.proto ./pkg/server/serverpb/status.proto ./pkg/server/serverpb/authentication.proto
buf protoc -Ipkg -I./vendor/github.com/gogo/protobuf -I./vendor/github.com/cockroachdb/errors -I./vendor/go.etcd.io -I./vendor/github.com/prometheus/client_model -I./vendor/github.com/grpc-ecosystem/grpc-gateway/third_party/googleapis --grpc-gateway_out=logtostderr=true,request_context=true:./pkg ./pkg/ts/tspb/timeseries.proto
gofmt -s -w ./pkg/server/serverpb/admin.pb.gw.go ./pkg/server/serverpb/status.pb.gw.go ./pkg/server/serverpb/authentication.pb.gw.go ./pkg/ts/tspb/timeseries.pb.gw.go
goimports -w ./pkg/server/serverpb/admin.pb.gw.go ./pkg/server/serverpb/status.pb.gw.go ./pkg/server/serverpb/authentication.pb.gw.go ./pkg/ts/tspb/timeseries.pb.gw.go
touch bin/.gw_protobuf_sources
mkdir -p pkg/sql/parser/gen
set -euo pipefail; \
awk '/func.*sqlSymUnion/ {print $(NF - 1)}' pkg/sql/parser/sql.y | \
sed -e 's/[]\/$*.^|[]/\\&/g' | \
sed -e "s/^/s_(type|token) <(/" | \
awk '{print $0")>_\\1 <union> /* <\\2> */_"}' > pkg/sql/parser/gen/types_regex.tmp; \
sed -E -f pkg/sql/parser/gen/types_regex.tmp < pkg/sql/parser/sql.y | \
awk -f pkg/sql/parser/replace_help_rules.awk | \
sed -Ee 's,//.*$,,g;s,/[*]([^*]|[*][^/])*[*]/, ,g;s/ +$//g' > pkg/sql/parser/gen/sql-gen.y.tmp || rm pkg/sql/parser/gen/sql-gen.y.tmp
mv -f pkg/sql/parser/gen/sql-gen.y.tmp pkg/sql/parser/gen/sql-gen.y
rm pkg/sql/parser/gen/types_regex.tmp
set -euo pipefail; \
  ret=$(cd pkg/sql/parser/gen && goyacc -p sql -o sql.go.tmp sql-gen.y); \
  if expr "$ret" : ".*conflicts" >/dev/null; then \
    echo "$ret"; exit 1; \
  fi
(echo "// Code generated by goyacc. DO NOT EDIT."; \
 echo "// GENERATED FILE DO NOT EDIT"; \
 cat pkg/sql/parser/gen/sql.go.tmp | \
 sed -E 's/^const ([A-Z][_A-Z0-9]*) =.*$/const \1 = lexbase.\1/g') > pkg/sql/parser/sql.go.tmp || rm pkg/sql/parser/sql.go.tmp
mv -f pkg/sql/parser/sql.go.tmp pkg/sql/parser/sql.go
goimports -w pkg/sql/parser/sql.go
mv -f pkg/sql/parser/helpmap_test.go.tmp pkg/sql/parser/helpmap_test.go
gofmt -s -w pkg/sql/parser/helpmap_test.go
(echo "// Code generated by make. DO NOT EDIT."; \
 echo "// GENERATED FILE DO NOT EDIT"; \
 echo; \
 echo "package lexbase"; \
 echo; \
 grep '^const [A-Z][_A-Z0-9]* ' pkg/sql/parser/gen/sql.go.tmp) > pkg/sql/lexbase/tokens.go.tmp || rm pkg/sql/lexbase/tokens.go.tmp
mv -f pkg/sql/lexbase/tokens.go.tmp pkg/sql/lexbase/tokens.go
go install -v optgen
GOFLAGS= bin/prereqs ./pkg/sql/opt/optgen/cmd/optgen > bin/optgen.d.tmp
mv -f bin/optgen.d.tmp bin/optgen.d
GOBIN='/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/bin' GOFLAGS= go install -ldflags '-X github.com/cockroachdb/cockroach/pkg/build.typ=development -extldflags "" -X "github.com/cockroachdb/cockroach/pkg/build.tag=v21.2.4" -X "github.com/cockroachdb/cockroach/pkg/build.rev=0c8df44947208da2f6234d2736e8ab6d3b0937c0" -X "github.com/cockroachdb/cockroach/pkg/build.cgoTargetTriple=x86_64-unknown-linux-gnu" -X "github.com/cockroachdb/cockroach/pkg/build.channel=source-archive"  -X "github.com/cockroachdb/cockroach/pkg/build.utcTime=2022/01/17 20:53:29"' -v ./pkg/sql/opt/optgen/cmd/optgen
github.com/cockroachdb/cockroach/pkg/sql/opt/optgen/lang
github.com/cockroachdb/cockroach/pkg/sql/opt/optgen/cmd/optgen
optgen -out pkg/sql/opt/memo/expr.og.go exprs pkg/sql/opt/ops/*.opt
optgen -out pkg/sql/opt/operator.og.go ops pkg/sql/opt/ops/*.opt
optgen -out pkg/sql/opt/xform/explorer.og.go explorer pkg/sql/opt/ops/*.opt pkg/sql/opt/xform/rules/*.opt
optgen -out pkg/sql/opt/norm/factory.og.go factory pkg/sql/opt/ops/*.opt pkg/sql/opt/norm/rules/*.opt
optgen -out pkg/sql/opt/rule_name.og.go rulenames pkg/sql/opt/ops/*.opt pkg/sql/opt/norm/rules/*.opt pkg/sql/opt/xform/rules/*.opt
stringer -output=pkg/sql/opt/rule_name_string.go -type=RuleName pkg/sql/opt/rule_name.go pkg/sql/opt/rule_name.og.go
optgen -out pkg/sql/opt/exec/factory.og.go execfactory pkg/sql/opt/exec/factory.opt
optgen -out pkg/sql/opt/exec/explain/explain_factory.og.go execexplain pkg/sql/opt/exec/factory.opt
GOFLAGS= go build -o cockroachoss -v  -mod=vendor -tags 'gss make x86_64_unknown_linux_gnu' -ldflags '-X github.com/cockroachdb/cockroach/pkg/build.typ=development -extldflags "" -X "github.com/cockroachdb/cockroach/pkg/build.tag=v21.2.4" -X "github.com/cockroachdb/cockroach/pkg/build.rev=0c8df44947208da2f6234d2736e8ab6d3b0937c0" -X "github.com/cockroachdb/cockroach/pkg/build.cgoTargetTriple=x86_64-unknown-linux-gnu" -X "github.com/cockroachdb/cockroach/pkg/build.channel=source-archive"  -X "github.com/cockroachdb/cockroach/pkg/build.utcTime=2022/01/17 20:53:30"' ./pkg/cmd/cockroach-oss
github.com/cockroachdb/cockroach/pkg/build/bazel
github.com/cockroachdb/cockroach/pkg/util/encoding/encodingtype
github.com/cockroachdb/cockroach/pkg/util/ring
github.com/jaegertracing/jaeger/model/json
github.com/lightstep/lightstep-tracer-go/constants
github.com/eapache/queue
github.com/jcmturner/gokrb5/v8/iana/etypeID
github.com/jcmturner/gokrb5/v8/iana/nametype
github.com/cockroachdb/cockroach/pkg/util/jsonbytes
github.com/cockroachdb/cockroach/pkg/util/syncutil
golang.org/x/net/context
github.com/cockroachdb/apd/v2
github.com/dustin/go-humanize
github.com/cockroachdb/cockroach/pkg/kv/kvserver/concurrency/lock
github.com/cockroachdb/cockroach/pkg/cli/exit
github.com/cockroachdb/cockroach/pkg/geo/geopb
golang.org/x/tools/container/intsets
github.com/cockroachdb/cockroach/pkg/util/version
github.com/cockroachdb/cockroach/pkg/util/caller
github.com/cockroachdb/cockroach/pkg/util/sysutil
github.com/cockroachdb/cockroach/pkg/util/log/logpb
github.com/cockroachdb/cockroach/pkg/util/log/logflags
github.com/cockroachdb/cockroach/pkg/util/timeutil
github.com/cockroachdb/cockroach/pkg/util/iterutil
github.com/cockroachdb/cockroach/pkg/util/humanizeutil
github.com/cockroachdb/cockroach/pkg/util/uint128
github.com/cockroachdb/cockroach/pkg/util/envutil
github.com/cockroachdb/cockroach/pkg/util/fileutil
github.com/cockroachdb/cockroach/pkg/settings
github.com/cockroachdb/cockroach/pkg/util/log/channel
github.com/cockroachdb/cockroach/pkg/util/log/logconfig
github.com/cockroachdb/cockroach/pkg/util/log/eventpb
github.com/cockroachdb/cockroach/pkg/util/log/severity
github.com/cockroachdb/cockroach/pkg/util/uuid
github.com/gogo/protobuf/jsonpb
github.com/golang/protobuf/descriptor
github.com/grpc-ecosystem/grpc-gateway/internal
github.com/cockroachdb/cockroach/pkg/build
github.com/cockroachdb/cockroach/pkg/util/randutil
google.golang.org/genproto/googleapis/api/httpbody
github.com/cockroachdb/cockroach/pkg/util/tracing/tracingpb
github.com/cockroachdb/cockroach/pkg/util
github.com/grpc-ecosystem/grpc-gateway/runtime
github.com/opentracing/opentracing-go/log
github.com/opentracing/opentracing-go
github.com/lightstep/lightstep-tracer-common/golang/gogo/collectorpb
github.com/lightstep/lightstep-tracer-common/golang/gogo/lightsteppb
github.com/shirou/gopsutil/internal/common
github.com/cockroachdb/cockroach/pkg/testutils/skip
github.com/opentracing/opentracing-go/ext
github.com/lightstep/lightstep-tracer-go/lightstep/rand
github.com/davecgh/go-spew/spew
github.com/grpc-ecosystem/grpc-opentracing/go/otgrpc
github.com/eapache/go-resiliency/breaker
github.com/shirou/gopsutil/cpu
github.com/shirou/gopsutil/mem
github.com/cockroachdb/cockroach/pkg/util/protoutil
github.com/shirou/gopsutil/net
github.com/lightstep/lightstep-tracer-common/golang/gogo/metricspb
github.com/shirou/gopsutil/process
github.com/eapache/go-xerial-snappy
github.com/jcmturner/dnsutils/v2
github.com/jcmturner/gofork/encoding/asn1
github.com/hashicorp/go-uuid
github.com/jcmturner/gokrb5/v8/crypto/etype
github.com/jcmturner/aescts/v2
github.com/jcmturner/gofork/x/crypto/pbkdf2
github.com/jcmturner/gokrb5/v8/crypto/common
golang.org/x/crypto/md4
github.com/jcmturner/gokrb5/v8/iana/chksumtype
github.com/jcmturner/gokrb5/v8/iana/patype
github.com/jcmturner/gokrb5/v8/crypto/rfc3961
github.com/jcmturner/gokrb5/v8/crypto/rfc3962
github.com/jcmturner/gokrb5/v8/crypto/rfc4757
github.com/jcmturner/gokrb5/v8/crypto/rfc8009
github.com/jcmturner/gokrb5/v8/iana
github.com/lightstep/lightstep-tracer-go/internal/metrics
github.com/jcmturner/gokrb5/v8/iana/addrtype
github.com/jcmturner/gokrb5/v8/iana/asnAppTag
github.com/jcmturner/gokrb5/v8/iana/errorcode
github.com/jcmturner/gokrb5/v8/iana/flags
github.com/jcmturner/gokrb5/v8/iana/keyusage
github.com/jcmturner/gokrb5/v8/krberror
github.com/jcmturner/gokrb5/v8/iana/adtype
github.com/jcmturner/gokrb5/v8/asn1tools
github.com/jcmturner/gokrb5/v8/config
github.com/jcmturner/gokrb5/v8/iana/msgtype
github.com/jcmturner/rpc/v2/ndr
github.com/pierrec/lz4/internal/xxh32
github.com/lightstep/lightstep-tracer-go
github.com/jcmturner/gokrb5/v8/types
github.com/rcrowley/go-metrics
github.com/pierrec/lz4
github.com/jcmturner/gokrb5/v8/crypto
github.com/cockroachdb/cockroach/pkg/docs
github.com/jcmturner/rpc/v2/mstypes
golang.org/x/net/internal/socks
github.com/cockroachdb/cockroach/pkg/cli/cliflags
github.com/apache/thrift/lib/go/thrift
github.com/go-logfmt/logfmt
github.com/opentracing-contrib/go-observer
github.com/jcmturner/gokrb5/v8/keytab
github.com/jcmturner/gokrb5/v8/pac
github.com/jcmturner/gokrb5/v8/gssapi
golang.org/x/net/proxy
github.com/jcmturner/gokrb5/v8/credentials
github.com/openzipkin-contrib/zipkin-go-opentracing/flag
github.com/openzipkin-contrib/zipkin-go-opentracing/types
github.com/petermattis/goid
github.com/pmezard/go-difflib/difflib
gopkg.in/DataDog/dd-trace-go.v1/ddtrace
github.com/openzipkin-contrib/zipkin-go-opentracing/wire
gopkg.in/DataDog/dd-trace-go.v1/ddtrace/ext
gopkg.in/DataDog/dd-trace-go.v1/ddtrace/internal
github.com/DataDog/datadog-go/statsd
github.com/philhofer/fwd
github.com/jcmturner/gokrb5/v8/messages
golang.org/x/time/rate
gopkg.in/DataDog/dd-trace-go.v1/internal
gopkg.in/DataDog/dd-trace-go.v1/internal/globalconfig
github.com/tinylib/msgp/msgp
gopkg.in/DataDog/dd-trace-go.v1/internal/version
github.com/cockroachdb/cockroach/pkg/sql/pgwire/pgcode
gopkg.in/DataDog/dd-trace-go.v1/internal/log
github.com/jcmturner/gokrb5/v8/kadmin
github.com/lib/pq/oid
github.com/lib/pq/scram
github.com/cockroachdb/cockroach/pkg/util/arith
github.com/biogo/store/llrb
github.com/jcmturner/gokrb5/v8/client
github.com/lib/pq
github.com/gogo/googleapis/google/rpc
github.com/golang/mock/gomock
github.com/cockroachdb/cockroach/pkg/util/interval
go.etcd.io/etcd/raft/v3/raftpb
github.com/Shopify/sarama
github.com/openzipkin-contrib/zipkin-go-opentracing/thrift/gen-go/scribe
github.com/openzipkin-contrib/zipkin-go-opentracing/thrift/gen-go/zipkincore
github.com/VividCortex/ewma
github.com/codahale/hdrhistogram
gopkg.in/DataDog/dd-trace-go.v1/ddtrace/tracer
github.com/beorn7/perks/quantile
github.com/cespare/xxhash/v2
github.com/prometheus/client_model/go
github.com/matttproud/golang_protobuf_extensions/pbutil
github.com/prometheus/common/internal/bitbucket.org/ww/goautoneg
github.com/prometheus/common/model
github.com/gogo/status
github.com/prometheus/procfs/internal/fs
github.com/prometheus/procfs/internal/util
github.com/cockroachdb/cockroach/pkg/util/stringencoding
github.com/cockroachdb/errors/extgrpc
github.com/prometheus/client_golang/prometheus/internal
github.com/cockroachdb/cockroach/pkg/sql/pgwire/pgerror
github.com/cockroachdb/cockroach/pkg/sql/lexbase
github.com/prometheus/procfs
github.com/prometheus/common/expfmt
github.com/cockroachdb/cockroach/pkg/util/leaktest
golang.org/x/crypto/blowfish
golang.org/x/crypto/ocsp
github.com/cockroachdb/cockroach/pkg/util/bitarray
github.com/cockroachdb/cockroach/pkg/util/duration
gopkg.in/DataDog/dd-trace-go.v1/ddtrace/opentracer
github.com/cockroachdb/cockroach/pkg/util/ipaddr
github.com/cockroachdb/cockroach/pkg/util/errorutil/unimplemented
github.com/cockroachdb/cockroach/pkg/util/timeofday
golang.org/x/crypto/bcrypt
github.com/cockroachdb/cockroach/pkg/util/timeutil/pgdate
golang.org/x/sync/errgroup
github.com/cockroachdb/cockroach/pkg/util/netutil/addr
github.com/cockroachdb/pebble/internal/invariants
github.com/cockroachdb/pebble/internal/fastrand
golang.org/x/exp/rand
github.com/cockroachdb/pebble/internal/rawalloc
github.com/cockroachdb/pebble/internal/manual
github.com/cockroachdb/pebble/internal/bytealloc
github.com/cockroachdb/pebble/vfs
github.com/cockroachdb/pebble/internal/humanize
github.com/cockroachdb/pebble/internal/rate
github.com/cockroachdb/pebble/internal/crc
github.com/DataDog/zstd
github.com/cockroachdb/pebble/internal/intern
github.com/google/btree
github.com/cockroachdb/cockroach/pkg/ccl/sqlproxyccl/idle
github.com/cockroachdb/cockroach/pkg/util/timetz
github.com/cenkalti/backoff
github.com/facebookgo/clock
github.com/cockroachdb/pebble/internal/base
github.com/prometheus/client_golang/prometheus
github.com/cockroachdb/pebble/vfs/atomicfs
github.com/cockroachdb/cockroach/pkg/util/encoding
github.com/cockroachdb/circuitbreaker
github.com/cockroachdb/cmux
github.com/cockroachdb/pebble/internal/arenaskl
github.com/cockroachdb/pebble/internal/batchskl
github.com/cockroachdb/pebble/internal/manifest
github.com/cockroachdb/pebble/internal/rangedel
github.com/cockroachdb/pebble/record
github.com/cockroachdb/cockroach/pkg/util/httputil
github.com/prometheus/client_golang/prometheus/graphite
github.com/jackc/chunkreader/v2
github.com/jackc/pgio
github.com/cockroachdb/cockroach/pkg/cli/clicfg
github.com/cockroachdb/cockroach/pkg/cli/clierror
github.com/cockroachdb/cockroach-go/v2/crdb
golang.org/x/term
github.com/jackc/pgproto3/v2
github.com/cockroachdb/cockroach/pkg/sql/scanner
github.com/jcmturner/goidentity/v6
github.com/cockroachdb/pebble/internal/private
github.com/cockroachdb/cockroach/pkg/blobs/blobspb
github.com/cockroachdb/cockroach/pkg/security/pprompt
github.com/openzipkin-contrib/zipkin-go-opentracing
github.com/jcmturner/gokrb5/v8/service
github.com/cockroachdb/cockroach/pkg/server/pgurl
github.com/golang/geo/s1
github.com/golang/geo/r1
github.com/jcmturner/gokrb5/v8/spnego
github.com/golang/geo/r3
github.com/twpayne/go-geom
github.com/golang/geo/r2
github.com/cockroachdb/pebble/internal/cache
github.com/pierrre/geohash
github.com/twpayne/go-kml
github.com/golang/geo/s2
github.com/cockroachdb/cockroach/pkg/geo/geos
github.com/lib/pq/auth/kerberos
github.com/twpayne/go-geom/xy/orientation
github.com/cockroachdb/cockroach/pkg/util/tracing
github.com/twpayne/go-geom/xy/internal/robustdeterminate
github.com/twpayne/go-geom/xy/location
github.com/cockroachdb/cockroach/pkg/kv/kvbase
github.com/cockroachdb/cockroach/pkg/cli/clisqlclient
github.com/stretchr/testify/assert
github.com/cockroachdb/cockroach/pkg/geo/wkt
github.com/twpayne/go-geom/encoding/wkbcommon
github.com/twpayne/go-geom/encoding/ewkb
github.com/twpayne/go-geom/encoding/geojson
github.com/twpayne/go-geom/encoding/ewkbhex
github.com/twpayne/go-geom/encoding/kml
github.com/twpayne/go-geom/encoding/wkb
github.com/twpayne/go-geom/encoding/wkt
github.com/cockroachdb/cockroach/pkg/util/log
github.com/twpayne/go-geom/bigxy
github.com/twpayne/go-geom/sorting
github.com/twpayne/go-geom/transform
github.com/twpayne/go-geom/xy/internal
github.com/twpayne/go-geom/xy/internal/raycrossing
github.com/twpayne/go-geom/xy/internal/hcoords
github.com/twpayne/go-geom/xy/internal/centralendpoint
github.com/twpayne/go-geom/xy/lineintersection
github.com/stretchr/testify/require
github.com/cockroachdb/cockroach/pkg/sql/privilege
github.com/twpayne/go-geom/encoding/wkbhex
github.com/twpayne/go-geom/xy/lineintersector
golang.org/x/text/internal/tag
github.com/cockroachdb/cockroach/pkg/sql/pgwire/pgnotice
github.com/cockroachdb/cockroach/pkg/sql/oidext
golang.org/x/text/internal/language
github.com/twpayne/go-geom/xy
github.com/cockroachdb/cockroach/pkg/util/treeprinter
github.com/cockroachdb/cockroach/pkg/util/unique
github.com/cockroachdb/cockroach/pkg/util/pretty
github.com/google/go-cmp/cmp/internal/flags
github.com/google/go-cmp/cmp/internal/diff
github.com/google/go-cmp/cmp/internal/function
github.com/google/go-cmp/cmp/internal/value
github.com/cockroachdb/cockroach/pkg/util/growstack
github.com/montanaflynn/stats
golang.org/x/text/internal/language/compact
github.com/google/go-cmp/cmp
golang.org/x/sync/syncmap
github.com/cockroachdb/cockroach/pkg/geo/geodist
golang.org/x/text/language
github.com/cockroachdb/cockroach/pkg/geo/geographiclib
github.com/cockroachdb/cockroach/pkg/util/ctxgroup
github.com/cockroachdb/cockroach/pkg/sql/enum
github.com/cockroachdb/cockroach/pkg/util/memzipper
github.com/cockroachdb/cockroach/pkg/geo/twkb
github.com/cockroachdb/cockroach/pkg/sql/colexecerror
github.com/cockroachdb/cockroach/pkg/util/hlc
github.com/cockroachdb/cockroach/pkg/util/metric
github.com/cockroachdb/cockroach/pkg/util/contextutil
github.com/cockroachdb/cockroach/pkg/util/quotapool
github.com/cockroachdb/cockroach/pkg/util/retry
github.com/cockroachdb/cockroach/pkg/util/log/logcrash
github.com/cockroachdb/cockroach/pkg/server/telemetry
github.com/cockroachdb/cockroach/pkg/ccl/sqlproxyccl/denylist
github.com/cockroachdb/cockroach/pkg/util/cache
github.com/cockroachdb/cockroach/pkg/util/errorutil
github.com/cockroachdb/cockroach/pkg/security/certmgr
github.com/cockroachdb/cockroach/pkg/sql/sqltelemetry
golang.org/x/text/internal/colltab
github.com/cockroachdb/cockroach/pkg/ccl/sqlproxyccl/throttler
github.com/cockroachdb/cockroach/pkg/util/fuzzystrmatch
github.com/cockroachdb/cockroach/pkg/util/ulid
github.com/cockroachdb/cockroach/pkg/sql/roleoption
github.com/cockroachdb/cockroach/pkg/featureflag
golang.org/x/text/collate
github.com/cockroachdb/cockroach/pkg/util/unaccent
github.com/knz/strtime
github.com/gorhill/cronexpr
github.com/cockroachdb/cockroach/pkg/util/syncutil/singleflight
github.com/cockroachdb/cockroach/pkg/kv/kvserver/diskmap
github.com/cockroachdb/cockroach/pkg/storage/fs
github.com/cockroachdb/cockroach/pkg/util/bufalloc
github.com/cockroachdb/pebble/bloom
github.com/cockroachdb/cockroach/pkg/kv/kvserver/apply
github.com/cockroachdb/cockroach/pkg/util/limit
github.com/cockroachdb/cockroach/pkg/util/metric/aggmetric
github.com/andy-kimball/arenaskl/internal/fastrand
github.com/andy-kimball/arenaskl
github.com/cockroachdb/cockroach/pkg/util/shuffle
go.etcd.io/etcd/raft/v3/quorum
github.com/cockroachdb/cockroach/pkg/kv/kvserver/readsummary/rspb
github.com/cockroachdb/cockroach/pkg/storage/enginepb
github.com/cockroachdb/cockroach/pkg/kv/kvserver/closedts/tracker
go.etcd.io/etcd/raft/v3/tracker
github.com/cockroachdb/cockroach/pkg/util/optional
go.etcd.io/etcd/raft/v3/confchange
github.com/cockroachdb/cockroach/pkg/sql/rowinfra
github.com/cockroachdb/cockroach/pkg/sql/scrub
github.com/marusama/semaphore
github.com/apache/arrow/go/arrow/bitutil
go.etcd.io/etcd/raft/v3
github.com/apache/arrow/go/arrow/decimal128
github.com/apache/arrow/go/arrow/float16
github.com/apache/arrow/go/arrow
github.com/apache/arrow/go/arrow/internal/debug
github.com/apache/arrow/go/arrow/internal/cpu
github.com/cockroachdb/cockroach/pkg/roachpb
github.com/google/flatbuffers/go
github.com/apache/arrow/go/arrow/memory
github.com/cockroachdb/cockroach/pkg/col/colserde/arrowserde
github.com/apache/arrow/go/arrow/array
github.com/edsrzf/mmap-go
github.com/dave/dst
github.com/dave/dst/decorator/resolver
github.com/dave/dst/decorator/resolver/gopackages
github.com/dave/dst/decorator/resolver/gotypes
github.com/cockroachdb/cockroach/pkg/util/cancelchecker
github.com/dgryski/go-metro
github.com/mattn/go-runewidth
github.com/olekukonko/tablewriter
github.com/axiomhq/hyperloglog
github.com/cockroachdb/cockroach/pkg/util/sort
github.com/cockroachdb/cockroach/pkg/sql/covering
github.com/cockroachdb/cockroach/pkg/sql/mutations
github.com/jackc/pgtype
github.com/emicklei/dot
github.com/cockroachdb/cockroach/pkg/sql/sessionphase
github.com/dave/dst/decorator
github.com/cockroachdb/cockroach/pkg/geo/geoprojbase
github.com/dave/dst/dstutil
github.com/cockroachdb/cockroach/pkg/sql/sqlfsm
github.com/cockroachdb/cockroach/pkg/sql/vtable
github.com/cockroachdb/cockroach/pkg/util/fsm
github.com/cockroachdb/cockroach/pkg/util/tracing/tracingservicepb
github.com/maruel/panicparse/stack
github.com/google/pprof/internal/elfexec
github.com/google/pprof/profile
github.com/ianlancetaylor/demangle
github.com/cockroachdb/cockroach/pkg/server/debug/goroutineui
github.com/google/pprof/third_party/d3
github.com/google/pprof/third_party/d3flamegraph
github.com/google/pprof/third_party/svgpan
github.com/cockroachdb/cockroach/pkg/util/encoding/csv
github.com/google/pprof/internal/plugin
github.com/google/pprof/internal/measurement
github.com/google/pprof/internal/symbolz
github.com/google/pprof/internal/transport
github.com/google/pprof/internal/graph
github.com/rcrowley/go-metrics/exp
github.com/cockroachdb/cockroach/pkg/util/cloudinfo
github.com/google/pprof/internal/binutils
github.com/cockroachdb/cockroach/pkg/util/system
github.com/shirou/gopsutil/host
github.com/google/pprof/internal/report
github.com/shirou/gopsutil/load
github.com/cockroachdb/cockroach/pkg/util/cgroups
github.com/google/pprof/internal/symbolizer
github.com/cockroachdb/cockroach/pkg/util/goschedstats
github.com/elastic/gosigar
github.com/shirou/gopsutil/disk
github.com/cockroachdb/cockroach/pkg/util/tracing/service
github.com/google/pprof/internal/driver
github.com/gorilla/mux
github.com/cockroachdb/cockroach/pkg/cli/clisqlexec
github.com/cockroachdb/cockroach/pkg/cli/democluster/api
github.com/knz/go-libedit/common
github.com/knz/go-libedit/unix
github.com/mattn/go-isatty
github.com/prometheus/client_golang/prometheus/promauto
github.com/jackc/pgconn/internal/ctxwatch
github.com/jackc/pgpassfile
github.com/jackc/pgservicefile
github.com/cockroachdb/cockroach/pkg/workload/histogram
golang.org/x/text/internal
golang.org/x/text/cases
github.com/google/pprof/driver
golang.org/x/text/runes
github.com/jackc/pgx/v4/internal/sanitize
github.com/jackc/puddle
github.com/aws/aws-sdk-go/aws/awserr
github.com/aws/aws-sdk-go/internal/shareddefaults
golang.org/x/text/secure/precis
github.com/aws/aws-sdk-go/internal/sync/singleflight
github.com/aws/aws-sdk-go/internal/ini
github.com/aws/aws-sdk-go/aws/endpoints
github.com/aws/aws-sdk-go/internal/sdkio
github.com/aws/aws-sdk-go/aws/client/metadata
github.com/jmespath/go-jmespath
github.com/aws/aws-sdk-go/aws/credentials
github.com/jackc/pgconn
github.com/aws/aws-sdk-go/internal/sdkrand
github.com/aws/aws-sdk-go/aws/credentials/processcreds
github.com/aws/aws-sdk-go/internal/strings
github.com/aws/aws-sdk-go/aws/awsutil
github.com/aws/aws-sdk-go/internal/sdkmath
github.com/aws/aws-sdk-go/internal/sdkuri
github.com/jackc/pgconn/stmtcache
github.com/aws/aws-sdk-go/aws/arn
github.com/mattn/go-ieproxy
github.com/jackc/pgx/v4
github.com/aws/aws-sdk-go/internal/s3shared/arn
github.com/Azure/azure-pipeline-go/pipeline
github.com/googleapis/gax-go/v2
github.com/Azure/azure-storage-blob-go/azblob
google.golang.org/genproto/googleapis/type/expr
google.golang.org/genproto/googleapis/iam/v1
github.com/jackc/pgx/v4/pgxpool
cloud.google.com/go/iam
google.golang.org/api/internal/third_party/uritemplates
google.golang.org/api/googleapi
cloud.google.com/go/internal/optional
google.golang.org/genproto/googleapis/rpc/code
cloud.google.com/go/internal
cloud.google.com/go/internal/trace
cloud.google.com/go/internal/version
google.golang.org/api/iterator
golang.org/x/net/context/ctxhttp
cloud.google.com/go/compute/metadata
golang.org/x/oauth2/internal
golang.org/x/oauth2
golang.org/x/oauth2/jws
google.golang.org/api/internal/gensupport
golang.org/x/oauth2/authhandler
golang.org/x/oauth2/google/internal/externalaccount
golang.org/x/oauth2/jwt
google.golang.org/api/internal/impersonate
golang.org/x/oauth2/google
google.golang.org/api/googleapi/transport
google.golang.org/api/transport/cert
google.golang.org/api/internal
google.golang.org/api/transport/http/internal/propagation
github.com/cockroachdb/cockroach/pkg/util/flagutil
github.com/cockroachdb/cockroach/pkg/util/sdnotify
google.golang.org/api/option
google.golang.org/api/transport/internal/dca
google.golang.org/api/option/internaloption
google.golang.org/api/transport/http
github.com/prometheus/client_golang/prometheus/promhttp
google.golang.org/api/storage/v1
github.com/cockroachdb/cockroach/pkg/clusterversion
github.com/cockroachdb/cockroach/pkg/settings/cluster
github.com/cockroachdb/cockroach/pkg/util/stop
github.com/cockroachdb/cockroach/pkg/util/mon
github.com/cockroachdb/cockroach/pkg/keys
github.com/cockroachdb/cockroach/pkg/security
github.com/cockroachdb/cockroach/pkg/util/netutil
github.com/cockroachdb/cockroach/pkg/util/grpcutil
github.com/cockroachdb/cockroach/pkg/ccl/sqlproxyccl/tenant
github.com/cockroachdb/cockroach/pkg/sql/inverted
github.com/cockroachdb/cockroach/pkg/sql/catalog/catconstants
github.com/cockroachdb/cockroach/pkg/sql/sessiondatapb
github.com/cockroachdb/cockroach/pkg/kv/kvserver/protectedts/ptpb
github.com/cockroachdb/cockroach/pkg/server/dumpstore
github.com/cockroachdb/cockroach/pkg/kv/kvclient/rangecache
github.com/cockroachdb/cockroach/pkg/kv/kvserver/closedts/ctpb
github.com/cockroachdb/cockroach/pkg/ccl/sqlproxyccl
github.com/cockroachdb/cockroach/pkg/ccl/sqlproxyccl/tenantdirsvr
github.com/cockroachdb/cockroach/pkg/kv/kvserver/liveness/livenesspb
github.com/cockroachdb/cockroach/pkg/kv/kvserver/closedts
github.com/cockroachdb/cockroach/pkg/kv/kvserver/constraint
github.com/cockroachdb/cockroach/pkg/sql/lex
github.com/cockroachdb/cockroach/pkg/sql/sessiondata
github.com/cockroachdb/cockroach/pkg/kv/kvserver/raftentry
github.com/cockroachdb/cockroach/pkg/kv/kvserver/split
github.com/cockroachdb/cockroach/pkg/kv/kvserver/kvserverpb
github.com/cockroachdb/cockroach/pkg/sql/types
github.com/cockroachdb/cockroach/pkg/multitenant/tenantcostmodel
github.com/cockroachdb/cockroach/pkg/kv/kvserver/tscache
github.com/cockroachdb/cockroach/pkg/server/status/statuspb
github.com/cockroachdb/cockroach/pkg/ts/tspb
github.com/cockroachdb/cockroach/pkg/util/span
github.com/cockroachdb/cockroach/pkg/util/stringarena
github.com/cockroachdb/cockroach/pkg/sql/optionalnodeliveness
github.com/cockroachdb/cockroach/pkg/server/goroutinedumper
github.com/cockroachdb/cockroach/pkg/sql/pgwire/identmap
github.com/cockroachdb/cockroach/pkg/security/securitytest
github.com/aws/aws-sdk-go/aws
cloud.google.com/go/storage
github.com/cockroachdb/cockroach/pkg/ts/catalog
github.com/cockroachdb/cockroach/pkg/kv/kvserver/observedts
github.com/cockroachdb/cockroach/pkg/kv/kvserver/batcheval/result
github.com/aws/aws-sdk-go/aws/request
github.com/aws/aws-sdk-go/private/protocol/eventstream
github.com/cockroachdb/cockroach/pkg/util/keysutil
github.com/cockroachdb/cockroach/pkg/workload/faker
github.com/cockroachdb/cockroach-go/v2/crdb/crdbpgx
github.com/cockroachdb/cockroach/pkg/workload/workloadimpl
github.com/aws/aws-sdk-go/aws/client
github.com/aws/aws-sdk-go/aws/corehandlers
github.com/aws/aws-sdk-go/private/protocol
github.com/aws/aws-sdk-go/aws/csm
github.com/aws/aws-sdk-go/aws/ec2metadata
github.com/aws/aws-sdk-go/private/protocol/rest
github.com/aws/aws-sdk-go/private/protocol/json/jsonutil
github.com/aws/aws-sdk-go/private/protocol/query/queryutil
github.com/aws/aws-sdk-go/private/protocol/xml/xmlutil
github.com/aws/aws-sdk-go/aws/credentials/ec2rolecreds
github.com/aws/aws-sdk-go/aws/signer/v4
github.com/aws/aws-sdk-go/private/protocol/jsonrpc
github.com/aws/aws-sdk-go/aws/credentials/endpointcreds
github.com/aws/aws-sdk-go/private/protocol/query
github.com/aws/aws-sdk-go/private/protocol/restjson
github.com/aws/aws-sdk-go/service/kms
github.com/aws/aws-sdk-go/aws/defaults
github.com/aws/aws-sdk-go/service/sts
github.com/aws/aws-sdk-go/internal/s3shared
github.com/aws/aws-sdk-go/service/sso
github.com/aws/aws-sdk-go/internal/s3shared/s3err
github.com/aws/aws-sdk-go/private/checksum
github.com/aws/aws-sdk-go/private/protocol/eventstream/eventstreamapi
github.com/aws/aws-sdk-go/private/protocol/restxml
github.com/aws/aws-sdk-go/service/sts/stsiface
github.com/shurcooL/sanitized_anchor_name
github.com/aws/aws-sdk-go/service/s3
github.com/aws/aws-sdk-go/service/sso/ssoiface
github.com/russross/blackfriday/v2
github.com/aws/aws-sdk-go/aws/credentials/stscreds
github.com/aws/aws-sdk-go/aws/credentials/ssocreds
github.com/aws/aws-sdk-go/aws/session
github.com/cpuguy83/go-md2man/v2/md2man
github.com/spf13/cobra/doc
github.com/knz/go-libedit
github.com/cockroachdb/cockroach/pkg/cli/clisqlshell
github.com/aws/aws-sdk-go/service/s3/s3iface
github.com/aws/aws-sdk-go/service/s3/s3manager
github.com/cockroachdb/cockroach/pkg/cli/clisqlcfg
github.com/cockroachdb/cockroach/pkg/geo/geoproj
github.com/cockroachdb/cockroach/pkg/geo
github.com/cockroachdb/cockroach/pkg/geo/geosegmentize
github.com/cockroachdb/cockroach/pkg/geo/geogen
github.com/cockroachdb/cockroach/pkg/util/json
github.com/cockroachdb/cockroach/pkg/geo/geogfn
github.com/cockroachdb/cockroach/pkg/geo/geomfn
github.com/cockroachdb/cockroach/pkg/col/typeconv
github.com/cockroachdb/cockroach/pkg/sql/protoreflect
github.com/cockroachdb/cockroach/pkg/geo/geoindex
github.com/cockroachdb/cockroach/pkg/geo/geotransform
github.com/cockroachdb/pebble/sstable
github.com/cockroachdb/pebble
github.com/cockroachdb/cockroach/pkg/base
github.com/cockroachdb/pebble/tool
github.com/cockroachdb/cockroach/pkg/sql/sqlliveness
github.com/cockroachdb/cockroach/pkg/testutils
github.com/cockroachdb/cockroach/pkg/gossip/resolver
github.com/cockroachdb/cockroach/pkg/spanconfig
github.com/cockroachdb/cockroach/pkg/util/admission
github.com/cockroachdb/cockroach/pkg/ui
github.com/cockroachdb/cockroach/pkg/storage
github.com/cockroachdb/cockroach/pkg/sql/sqlinstance
github.com/cockroachdb/cockroach/pkg/sql/sqlliveness/slinstance
github.com/cockroachdb/cockroach/pkg/ui/distoss
github.com/cockroachdb/cockroach/pkg/kv
github.com/cockroachdb/cockroach/pkg/kv/kvclient
github.com/cockroachdb/cockroach/pkg/kv/kvserver/kvserverbase
github.com/cockroachdb/cockroach/pkg/multitenant
github.com/cockroachdb/cockroach/pkg/kv/kvserver/protectedts
github.com/cockroachdb/cockroach/pkg/kv/kvserver/idalloc
github.com/cockroachdb/cockroach/pkg/internal/client/requestbatcher
github.com/cockroachdb/cockroach/pkg/sql/sem/tree
github.com/cockroachdb/cockroach/pkg/kv/kvserver/txnrecovery
github.com/cockroachdb/cockroach/pkg/kv/kvprober
github.com/cockroachdb/cockroach/pkg/kv/kvserver/tenantrate
github.com/cockroachdb/cockroach/pkg/kv/kvserver/protectedts/ptcache
github.com/cockroachdb/cockroach/pkg/kv/kvserver/protectedts/ptverifier
github.com/cockroachdb/cockroach/pkg/kv/kvserver/txnwait
github.com/cockroachdb/cockroach/pkg/startupmigrations/leasemanager
github.com/cockroachdb/cockroach/pkg/kv/kvserver/abortspan
github.com/cockroachdb/cockroach/pkg/kv/kvserver/spanset
github.com/cockroachdb/cockroach/pkg/kv/kvserver/rditer
github.com/cockroachdb/cockroach/pkg/kv/kvserver/readsummary
github.com/cockroachdb/cockroach/pkg/kv/kvserver/stateloader
github.com/cockroachdb/cockroach/pkg/kv/kvserver/rangefeed
github.com/cockroachdb/cockroach/pkg/kv/bulk
github.com/cockroachdb/cockroach/pkg/kv/kvserver/gc
github.com/cockroachdb/cockroach/pkg/cli/syncbench
github.com/cockroachdb/cockroach/pkg/kv/kvserver/spanlatch
github.com/cockroachdb/cockroach/pkg/kv/kvserver/intentresolver
github.com/cockroachdb/cockroach/pkg/kv/kvserver/concurrency
github.com/cockroachdb/cockroach/pkg/sql/sem/transform
github.com/cockroachdb/cockroach/pkg/sql/memsize
github.com/cockroachdb/cockroach/pkg/streaming
github.com/cockroachdb/cockroach/pkg/sql/colexec/execgen
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexeccmp
github.com/cockroachdb/cockroach/pkg/sql/schemachange
github.com/cockroachdb/cockroach/pkg/sql/sqlstats/persistedsqlstats/sqlstatsutil
github.com/cockroachdb/cockroach/pkg/sql/parser
github.com/cockroachdb/cockroach/pkg/col/coldata
github.com/cockroachdb/cockroach/pkg/sql/pgwire/hba
github.com/cockroachdb/cockroach/pkg/sql/colmem
github.com/cockroachdb/cockroach/pkg/col/colserde
github.com/cockroachdb/cockroach/pkg/workload
github.com/cockroachdb/cockroach/pkg/workload/bank
github.com/cockroachdb/cockroach/pkg/workload/workloadsql
github.com/cockroachdb/cockroach/pkg/workload/bulkingest
github.com/cockroachdb/cockroach/pkg/workload/examples
github.com/cockroachdb/cockroach/pkg/workload/kv
github.com/cockroachdb/cockroach/pkg/workload/movr
github.com/cockroachdb/cockroach/pkg/workload/tpcc
github.com/cockroachdb/cockroach/pkg/workload/tpch
github.com/cockroachdb/cockroach/pkg/workload/ycsb
github.com/cockroachdb/cockroach/pkg/workload/cli
github.com/cockroachdb/cockroach/pkg/sql/faketreeeval
github.com/cockroachdb/cockroach/pkg/sql/catalog/descpb
github.com/cockroachdb/cockroach/pkg/sql/sqlerrors
github.com/cockroachdb/cockroach/pkg/sql/paramparse
github.com/cockroachdb/cockroach/pkg/sql/opt/cat
github.com/cockroachdb/cockroach/pkg/sql/catalog
github.com/cockroachdb/cockroach/pkg/sql/contentionpb
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scop
github.com/cockroachdb/cockroach/pkg/sql/sqlliveness/slstorage
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scpb
github.com/cockroachdb/cockroach/pkg/sql/contention
github.com/cockroachdb/cockroach/pkg/sql/sqlliveness/slprovider
github.com/cockroachdb/cockroach/pkg/config/zonepb
github.com/cockroachdb/cockroach/pkg/sql/catalog/catalogkeys
github.com/cockroachdb/cockroach/pkg/sql/catalog/multiregion
github.com/cockroachdb/cockroach/pkg/sql/catalog/catprivilege
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scexec/descriptorutils
github.com/cockroachdb/cockroach/pkg/sql/catalog/nstree
github.com/cockroachdb/cockroach/pkg/sql/catalog/colinfo
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scgraph
github.com/cockroachdb/cockroach/pkg/sql/catalog/schemadesc
github.com/cockroachdb/cockroach/pkg/sql/catalog/typedesc
github.com/cockroachdb/cockroach/pkg/rpc
github.com/cockroachdb/cockroach/pkg/testutils/sqlutils
github.com/cockroachdb/cockroach/pkg/server/diagnostics/diagnosticspb
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scplan
github.com/cockroachdb/cockroach/pkg/sql/catalog/dbdesc
github.com/cockroachdb/cockroach/pkg/sql/sqlutil
github.com/cockroachdb/cockroach/pkg/sql/catalog/schemaexpr
github.com/cockroachdb/cockroach/pkg/sql/rowenc
github.com/cockroachdb/cockroach/pkg/scheduledjobs
github.com/cockroachdb/cockroach/pkg/util/tracing/zipper
github.com/cockroachdb/cockroach/pkg/kv/kvserver/protectedts/ptstorage
github.com/cockroachdb/cockroach/pkg/sql/opt
github.com/cockroachdb/cockroach/pkg/sql/pgwire/pgwirebase
github.com/cockroachdb/cockroach/pkg/sql/catalog/catformat
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scgraphviz
github.com/cockroachdb/cockroach/pkg/server/tracedumper
github.com/cockroachdb/cockroach/pkg/rpc/nodedialer
github.com/cockroachdb/cockroach/pkg/spanconfig/spanconfigkvaccessor
github.com/cockroachdb/cockroach/pkg/sql/opt/constraint
github.com/cockroachdb/cockroach/pkg/util/tracing/collector
github.com/cockroachdb/cockroach/pkg/blobs
github.com/cockroachdb/cockroach/pkg/kv/kvserver/closedts/sidetransport
github.com/cockroachdb/cockroach/pkg/col/coldataext
github.com/cockroachdb/cockroach/pkg/sql/opt/invertedexpr
github.com/cockroachdb/cockroach/pkg/sql/colencoding
github.com/cockroachdb/cockroach/pkg/sql/catalog/tabledesc
github.com/cockroachdb/cockroach/pkg/sql/rowcontainer
github.com/cockroachdb/cockroach/pkg/cloud
github.com/cockroachdb/cockroach/pkg/sql/opt/exec
github.com/cockroachdb/cockroach/pkg/sql/opt/props
github.com/cockroachdb/cockroach/pkg/cloud/amazon
github.com/cockroachdb/cockroach/pkg/kv/kvserver/batcheval
github.com/cockroachdb/cockroach/pkg/cloud/azure
github.com/cockroachdb/cockroach/pkg/jobs/jobspb
github.com/cockroachdb/cockroach/pkg/sql/span
github.com/cockroachdb/cockroach/pkg/sql/opt/exec/explain
github.com/cockroachdb/cockroach/pkg/cloud/gcp
github.com/cockroachdb/cockroach/pkg/cloud/httpsink
github.com/cockroachdb/cockroach/pkg/sql/opt/props/physical
github.com/cockroachdb/cockroach/pkg/cloud/nodelocal
github.com/cockroachdb/cockroach/pkg/cloud/nullsink
github.com/cockroachdb/cockroach/pkg/cloud/userfile/filetable
github.com/cockroachdb/cockroach/pkg/sql/catalog/systemschema
github.com/cockroachdb/cockroach/pkg/sql/catalog/resolver
github.com/cockroachdb/cockroach/pkg/cloud/userfile
github.com/cockroachdb/cockroach/pkg/cloud/impl
github.com/cockroachdb/cockroach/pkg/sql/catalog/bootstrap
github.com/cockroachdb/cockroach/pkg/sql/catalog/catalogkv
github.com/cockroachdb/cockroach/pkg/config
github.com/cockroachdb/cockroach/pkg/gossip
github.com/cockroachdb/cockroach/pkg/sql/sem/builtins
github.com/cockroachdb/cockroach/pkg/sql/gcjob/gcjobnotifier
github.com/cockroachdb/cockroach/pkg/sql/stmtdiagnostics
github.com/cockroachdb/cockroach/pkg/kv/kvserver/liveness
github.com/cockroachdb/cockroach/pkg/kv/kvclient/kvcoord
github.com/cockroachdb/cockroach/pkg/server/status
github.com/cockroachdb/cockroach/pkg/kv/kvserver
github.com/cockroachdb/cockroach/pkg/sql/physicalplan/replicaoracle
github.com/cockroachdb/cockroach/pkg/kv/kvclient/rangefeed
github.com/cockroachdb/cockroach/pkg/sql/catalog/lease
github.com/cockroachdb/cockroach/pkg/sql/catalog/hydratedtables
github.com/cockroachdb/cockroach/pkg/sql/catalog/descs
github.com/cockroachdb/cockroach/pkg/testutils/serverutils
github.com/cockroachdb/cockroach/pkg/sql/sessioninit
github.com/cockroachdb/cockroach/pkg/sql/stats
github.com/cockroachdb/cockroach/pkg/sql/randgen
github.com/cockroachdb/cockroach/pkg/jobs
github.com/cockroachdb/cockroach/pkg/sql/catalog/seqexpr
github.com/cockroachdb/cockroach/pkg/sql/execinfrapb
github.com/cockroachdb/cockroach/pkg/sql/opt/memo
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scexec/scmutationexec
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scbuild
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scexec
github.com/cockroachdb/cockroach/pkg/spanconfig/spanconfigmanager
github.com/cockroachdb/cockroach/pkg/sql/doctor
github.com/cockroachdb/cockroach/pkg/sql/delegate
github.com/cockroachdb/cockroach/pkg/kv/kvserver/reports
github.com/cockroachdb/cockroach/pkg/kv/kvserver/protectedts/ptreconcile
github.com/cockroachdb/cockroach/pkg/ts
github.com/cockroachdb/cockroach/pkg/kv/kvserver/protectedts/ptprovider
github.com/cockroachdb/cockroach/pkg/jobs/jobsprotectedts
github.com/cockroachdb/cockroach/pkg/sql/execstats
github.com/cockroachdb/cockroach/pkg/sql/row
github.com/cockroachdb/cockroach/pkg/server/serverpb
github.com/cockroachdb/cockroach/pkg/sql/sqlstats
github.com/cockroachdb/cockroach/pkg/server/settingswatcher
github.com/cockroachdb/cockroach/pkg/sql/sqlinstance/instancestorage
github.com/cockroachdb/cockroach/pkg/sql/execinfra
github.com/cockroachdb/cockroach/pkg/sql/sqlinstance/instanceprovider
github.com/cockroachdb/cockroach/pkg/sql/querycache
github.com/cockroachdb/cockroach/pkg/sql/opt/ordering
github.com/cockroachdb/cockroach/pkg/sql/opt/norm
github.com/cockroachdb/cockroach/pkg/sql/colexecop
github.com/cockroachdb/cockroach/pkg/sql/colconv
github.com/cockroachdb/cockroach/pkg/sql/colcontainer
github.com/cockroachdb/cockroach/pkg/sql/backfill
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecspan
github.com/cockroachdb/cockroach/pkg/sql/flowinfra
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecargs
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecutils
github.com/cockroachdb/cockroach/pkg/sql/physicalplan
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexechash
github.com/cockroachdb/cockroach/pkg/sql/colflow/colrpc
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecbase
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecagg
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecproj
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecsel
github.com/cockroachdb/cockroach/pkg/sql/colfetcher
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecwindow
github.com/cockroachdb/cockroach/pkg/migration
github.com/cockroachdb/cockroach/pkg/migration/migrationcluster
github.com/cockroachdb/cockroach/pkg/kv/kvclient/kvtenant
github.com/cockroachdb/cockroach/pkg/sql/idxusage
github.com/cockroachdb/cockroach/pkg/sql/sqlstats/ssmemstorage
github.com/cockroachdb/cockroach/pkg/server/debug/pprofui
github.com/cockroachdb/cockroach/pkg/sql/colexec/colexecjoin
github.com/cockroachdb/cockroach/pkg/sql/sqlstats/sslocal
github.com/cockroachdb/cockroach/pkg/server/debug
github.com/cockroachdb/cockroach/pkg/sql/opt/partialidx
github.com/cockroachdb/cockroach/pkg/sql/opt/idxconstraint
github.com/cockroachdb/cockroach/pkg/sql/sqlstats/persistedsqlstats
github.com/cockroachdb/cockroach/pkg/sql/opt/invertedidx
github.com/cockroachdb/cockroach/pkg/sql/rowexec
github.com/cockroachdb/cockroach/pkg/sql/opt/xform
github.com/cockroachdb/cockroach/pkg/sql/opt/optgen/exprgen
github.com/cockroachdb/cockroach/pkg/sql/opt/exec/execbuilder
github.com/cockroachdb/cockroach/pkg/sql/rowflow
github.com/cockroachdb/cockroach/pkg/sql/opt/optbuilder
github.com/cockroachdb/cockroach/pkg/sql/colexec
github.com/cockroachdb/cockroach/pkg/sql/colexec/colbuilder
github.com/cockroachdb/cockroach/pkg/sql/colflow
github.com/cockroachdb/cockroach/pkg/sql/distsql
github.com/cockroachdb/cockroach/pkg/sql
github.com/cockroachdb/cockroach/pkg/migration/migrationjob
github.com/cockroachdb/cockroach/pkg/startupmigrations
github.com/cockroachdb/cockroach/pkg/server/diagnostics
github.com/cockroachdb/cockroach/pkg/server/heapprofiler
github.com/cockroachdb/cockroach/pkg/spanconfig/spanconfigjob
github.com/cockroachdb/cockroach/pkg/sql/schemachanger/scjob
github.com/cockroachdb/cockroach/pkg/sql/gcjob
github.com/cockroachdb/cockroach/pkg/sql/pgwire
github.com/cockroachdb/cockroach/pkg/migration/migrations
github.com/cockroachdb/cockroach/pkg/migration/migrationmanager
github.com/cockroachdb/cockroach/pkg/server
github.com/cockroachdb/cockroach/pkg/cli/clierrorplus
github.com/cockroachdb/cockroach/pkg/cli/democluster
github.com/cockroachdb/cockroach/pkg/cli
github.com/cockroachdb/cockroach/pkg/cmd/cockroach-oss
go install -v docgen
GOFLAGS= bin/prereqs ./pkg/cmd/docgen > bin/docgen.d.tmp
mv -f bin/docgen.d.tmp bin/docgen.d
GOBIN='/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach/bin' GOFLAGS= go install -ldflags '-X github.com/cockroachdb/cockroach/pkg/build.typ=development -extldflags ""' -v ./pkg/cmd/docgen
golang.org/x/net/html/atom
github.com/golang-commonmark/html
github.com/golang-commonmark/linkify
github.com/golang-commonmark/puny
github.com/golang-commonmark/mdurl
golang.org/x/net/html
github.com/cockroachdb/cockroach/pkg/internal/rsg/yacc
github.com/cockroachdb/cockroach/pkg/geo/geoproj
github.com/andybalholm/cascadia
github.com/PuerkitoBio/goquery
github.com/cockroachdb/cockroach/pkg/cmd/docgen/extract
github.com/cockroachdb/cockroach/pkg/geo/geotransform
github.com/golang-commonmark/markdown
github.com/cockroachdb/cockroach/pkg/cmd/docgen
rm -f docs/generated/sql/bnf/*.bnf
docgen grammar bnf docs/generated/sql/bnf --quiet
touch bin/.docgen_bnfs
docgen functions docs/generated/sql --quiet
touch bin/.docgen_functions
./build/bazelutil/generate_redact_safe.sh >docs/generated/redact_safe.md.tmp || { rm -f docs/generated/redact_safe.md.tmp; exit 1; }
./build/bazelutil/generate_redact_safe.sh: line 8: git: command not found
make[1]: *** [Makefile:1534: docs/generated/redact_safe.md] Error 1
make[1]: Leaving directory '/build/cockroach-v21.2.4/src/github.com/cockroachdb/cockroach'
make: *** [Makefile:6: buildoss] Error 2
builder for '/nix/store/zgabjf3hrgccqqy0vmisaprcsx9x2ipm-cockroach-21.2.4.drv' failed with exit code 2
error: build of '/nix/store/zgabjf3hrgccqqy0vmisaprcsx9x2ipm-cockroach-21.2.4.drv' failed

It looks like it is trying to call `git-grep`, but the working directory is not a git repo because it is downloaded from the release tarballs? I'm not 100% sure this is actually breaking the build though.
