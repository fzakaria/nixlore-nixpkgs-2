From: "ankhers" <ankhers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] CockroachDB: 20.1.8 -> {20.2.18, 21.1.13, 21.2.4}
Date: Wed, 19 Jan 2022 20:31:55 +0000
Message-ID: <152626.c1016844528@nixpkgs.nixlore.dev>
In-Reply-To: <152626@nixpkgs.nixlore.dev>
References: <152626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/152626#issuecomment-1016844528
X-GitHub-Login: ankhers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> GOPATH is a red herring. The issue is "missing" ps. Try to apply the patch again and it should work (TM) :)

Applying the patch still ended up with an error about the `GOPATH`.

> So maybe try with fetchFromGitHub + no custom buildPhase

these derivations will be built:
  /nix/store/6b7j06423fzjbrqcssc6638f6iy5h5l1-cockroach-21.2.4.drv
building '/nix/store/6b7j06423fzjbrqcssc6638f6iy5h5l1-cockroach-21.2.4.drv'...
unpacking sources
unpacking source archive /nix/store/rr350ldvxy9h0k823k0vg6xskz2bx3jl-source
source root is source
patching sources
patching script interpreter paths in .
./scripts/azworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/bench: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/diff-example.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/purge-terraform.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/verify-release-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/plandiff: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/log2html.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/roachtest-gobench.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/pprof: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/torch: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/ls-files.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/localmetrics/import-csv.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./scripts/goescape: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/tag-custom-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/git-blame-stats.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./scripts/winworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/deplicense.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/gceworker.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./scripts/authors.sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./tools/bazel: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/testdata/psql/test-psql.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/testdata/psql/test-psql-unix.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/testdata/psql/test-psql-notls.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/prepare.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/compose/gss/kdc/start.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/acceptance/compose/gss/psql/start.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/acceptance/compose/gss/python/start.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/acceptance/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/roachtest/roachstress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/roachprod/docker/entrypoint.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/roachprod/docker/build.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/roachprod/docker/push.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/cmd/bazci/testdata/bazel-bin/pkg/cmd/fake_bin/fake_bin_/fake_bin: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/geo/wkt/generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/geo/geomfn/bench.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/compose/prepare.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/compose/run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/util/leaktest/add-leaktest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/util/leaktest/check-leaktest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/util/fsm/gen/reports.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/util/interval/generic/gen.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/ui/workspaces/db-console/scripts/font-gen: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/security/securitytest/test_certs/regenerate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/roachprod/install/scripts/start_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/sql/pgwire/pgcode/generate.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./pkg/sql/parser/help_gen_test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/sql/parser/sql-gen.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/sql/catalog/catalogkv/testdata/unwrap_validation/fkupgrade/generate.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/sql/opt/testutils/opttester/testfixtures/rewrite_stats.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./pkg/ccl/sqlproxyccl/run_proxy.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-random-syntax.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-nightly-pebble-metamorphic.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-assert-clean.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-testrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/bootstrap-ssd.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/install-azure-cli.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/bootstrap-debian.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/autoshutdown.cron.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bootstrap/bootstrap-unison.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/testrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/maybe_stressrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/lint_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/maybe_stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/unit_tests_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/unit_tests.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/lint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/bench_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/testrace_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/bench.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/tests/maybe_stress_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_impl.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_linux_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_windows_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_linux_arm64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity/cockroach/ci/builds/build_macos_x86_64.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-testlogic-verbose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/go-version-check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-publish-s3-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/verify-archive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-verify-archive.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-weekly-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelutil/bazel-generate.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelutil/check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelutil/generate_redact_safe.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelutil/stamp.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/deploy/cockroach.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./build/release/teamcity-mark-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-mark-build-internal-rc.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-publish-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-make-and-publish-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-mark-build-qualified.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-update-latest-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-roachtest-qualification.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-publish-redhat-release.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-mark-build-internal-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/release/teamcity-mark-as-tested.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-publish-artifacts.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/toolchains/toolchainbuild/buildtoolchains.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/toolchains/toolchainbuild/perform-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-rebuild-agent.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/builder/mkrelease.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/builder/entrypoint.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-urlcheck.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/disable-hyperv-timesync.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-roachtest-invoke.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-compile-build.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-docs-issue-generation.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-build-test-binary.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-build-toolchains.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-nightly-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-test.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-compile-builds.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-testlogicrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-trigger.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-reset-nightlies.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-compose.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-maybe-stressrace.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-bless-provisional-binaries.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-check.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-check-genfiles.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/werror.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/bazelbuilder/autom4te: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-maybe-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-nightly-pebble.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-local-roachtest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-roachtest-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/node-run.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-sqllogictest.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-stress.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-go-test-precompiled.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-acceptance.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-test-deadlock.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/vendor_rebuild.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/teamcity-bench.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./build/builder.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/post-checkout: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/prepare-commit-msg: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/post-rewrite: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/post-merge: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./githooks/commit-msg: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./cloud/kubernetes/demo.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/geos/tools/findclassfiles: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/tools/ci/script_autotools.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./c-deps/geos/tools/ci/script_cmake.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./c-deps/geos/tools/ci/script.sh: interpreter directive changed from "#!/bin/bash -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash -e"
./c-deps/geos/tools/astyle.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/debian/rules: interpreter directive changed from "#!/usr/bin/make -f" to "/nix/store/ba439awj33pw4l4bj95k4dy58nx69b8v-gnumake-4.3/bin/make -f"
./c-deps/geos/debian/makedoc: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/tests/xmltester/safe_to_xml.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/tests/xmltester/JTSXMLTester.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/geos/doc/example.tosql: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/lib/krb5/krb/transit-tests: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/lib/rpc/unit-test/rpc_test_setup.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kdc/rtscript: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/scripts/inst-hdrs.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/cli/k5srvutil.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/find-make.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/init_db: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/start_servers: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/env-setup.shin: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/stop_servers: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/stop_servers_local: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/kadmin/testing/scripts/start_servers_local: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/ren2long: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/mkinstalldirs: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/move-if-changed: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/config/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/check-ac-syms: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/getsyms: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/krb5-send-pr.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/lndir: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/trim-valgrind-logs: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/mkrel: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/ss/config_script: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/ss/mk_cmds.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/et/compile_et.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/util/et/config_script: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/krb5/src/tests/dejagnu/pkinit-certs/make-certs.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh -e"
./c-deps/krb5/src/tests/dejagnu/proxy-certs/make-certs.sh: interpreter directive changed from "#!/bin/sh -e" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh -e"
./c-deps/krb5/src/build-tools/krb5-config.in: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/proj/src/runmultistresstest.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/proj/travis/add_deploy_key.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/travis/before_install.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/travis/docker.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/travis/build_docs.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/travis/deploy_website.sh: interpreter directive changed from "#!/bin/bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./c-deps/proj/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/build-aux/install-sh: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/build-aux/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/build-aux/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/coverage.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/autogen.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/jemalloc_mangle.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/jemalloc.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/private_namespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/smoothstep.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/size_classes.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/public_unnamespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/private_unnamespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/internal/public_namespace.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/jemalloc/include/jemalloc/jemalloc_rename.sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/missing: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/install-sh: interpreter directive changed from "#!/bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/compile: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/config.sub: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/config.guess: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./c-deps/libedit/depcomp: interpreter directive changed from "#! /bin/sh" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/sh"
./monitoring/demo/config/roach-init.sh: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
./dev: interpreter directive changed from "#!/usr/bin/env bash" to "/nix/store/iqprjr5k5385bhf1dzj07zwd5p43py1n-bash-5.1-p12/bin/bash"
configuring
building
Building subPackage ./pkg/acceptance
github.com/cockroachdb/errors/stdstrings
github.com/cockroachdb/cockroach/pkg/build/bazel
github.com/cockroachdb/cockroach/pkg/util/encoding/encodingtype
golang.org/x/sys/internal/unsafeheader
github.com/cockroachdb/cockroach/pkg/util/jsonbytes
google.golang.org/protobuf/internal/flags
google.golang.org/protobuf/internal/set
github.com/cockroachdb/cockroach/pkg/util/ring
google.golang.org/grpc/serviceconfig
github.com/jaegertracing/jaeger/model/json
github.com/lightstep/lightstep-tracer-go/constants
github.com/eapache/queue
github.com/cockroachdb/redact/internal/rfmt/fmtsort
github.com/cockroachdb/cockroach/pkg/util/syncutil
github.com/dustin/go-humanize
github.com/cockroachdb/redact/interfaces
github.com/spf13/pflag
github.com/cockroachdb/redact/internal/fmtforward
github.com/gogo/protobuf/sortkeys
github.com/gogo/protobuf/proto
github.com/kr/text
github.com/cockroachdb/redact/internal/markers
github.com/pkg/errors
github.com/cockroachdb/redact/internal/redact
github.com/cockroachdb/logtags
github.com/cockroachdb/redact/internal/escape
github.com/cockroachdb/sentry-go
golang.org/x/tools/container/intsets
github.com/kr/pretty
github.com/cockroachdb/apd/v2
github.com/cockroachdb/redact/internal/buffer
github.com/cockroachdb/cockroach/pkg/util/caller
github.com/cockroachdb/redact/internal/rfmt
golang.org/x/sys/unix
gopkg.in/yaml.v2
github.com/cockroachdb/cockroach/pkg/util/log/logflags
google.golang.org/protobuf/internal/detrand
google.golang.org/protobuf/internal/errors
google.golang.org/protobuf/encoding/protowire
github.com/cockroachdb/redact/builder
google.golang.org/protobuf/internal/pragma
google.golang.org/protobuf/internal/version
github.com/grpc-ecosystem/grpc-gateway/utilities
google.golang.org/protobuf/reflect/protoreflect
google.golang.org/grpc/codes
github.com/cockroachdb/cockroach/pkg/util/humanizeutil
google.golang.org/grpc/internal/grpclog
github.com/cockroachdb/redact
google.golang.org/grpc/metadata
github.com/opentracing/opentracing-go/log
google.golang.org/grpc/grpclog
github.com/cockroachdb/cockroach/pkg/util/envutil
github.com/cockroachdb/cockroach/pkg/cli/exit
golang.org/x/net/context
github.com/opentracing/opentracing-go
github.com/cockroachdb/cockroach/pkg/util/randutil
golang.org/x/net/internal/timeseries
google.golang.org/grpc/backoff
google.golang.org/grpc/connectivity
google.golang.org/grpc/attributes
google.golang.org/protobuf/internal/encoding/messageset
google.golang.org/protobuf/internal/strs
google.golang.org/protobuf/internal/genid
google.golang.org/protobuf/internal/order
google.golang.org/protobuf/runtime/protoiface
google.golang.org/protobuf/reflect/protoregistry
google.golang.org/protobuf/internal/descfmt
google.golang.org/protobuf/internal/encoding/text
google.golang.org/protobuf/internal/descopts
google.golang.org/protobuf/internal/encoding/json
github.com/opentracing/opentracing-go/ext
golang.org/x/net/trace
google.golang.org/grpc/internal/credentials
google.golang.org/grpc/internal/grpcrand
google.golang.org/protobuf/proto
google.golang.org/grpc/encoding
google.golang.org/grpc/internal/backoff
google.golang.org/grpc/internal/balancerload
google.golang.org/protobuf/internal/encoding/defval
google.golang.org/grpc/internal/buffer
google.golang.org/grpc/internal/envconfig
google.golang.org/grpc/internal/grpcsync
golang.org/x/text/transform
golang.org/x/text/unicode/bidi
golang.org/x/net/http2/hpack
google.golang.org/grpc/internal/syscall
google.golang.org/grpc/keepalive
google.golang.org/grpc/stats
google.golang.org/grpc/tap
github.com/shirou/gopsutil/internal/common
github.com/lightstep/lightstep-tracer-go/lightstep/rand
golang.org/x/text/unicode/norm
github.com/davecgh/go-spew/spew
google.golang.org/protobuf/encoding/prototext
google.golang.org/protobuf/internal/filedesc
golang.org/x/text/secure/bidirule
github.com/eapache/go-resiliency/breaker
github.com/golang/snappy
github.com/jcmturner/gofork/encoding/asn1
github.com/shirou/gopsutil/cpu
github.com/shirou/gopsutil/mem
github.com/shirou/gopsutil/net
github.com/gogo/protobuf/protoc-gen-gogo/descriptor
github.com/gogo/protobuf/types
golang.org/x/net/idna
github.com/lightstep/lightstep-tracer-common/golang/gogo/lightsteppb
github.com/eapache/go-xerial-snappy
github.com/jcmturner/gokrb5/v8/asn1tools
github.com/jcmturner/dnsutils/v2
github.com/shirou/gopsutil/process
github.com/jcmturner/gokrb5/v8/iana/etypeID
github.com/hashicorp/go-uuid
github.com/jcmturner/gokrb5/v8/iana/nametype
github.com/jcmturner/gokrb5/v8/config
github.com/jcmturner/gokrb5/v8/crypto/etype
github.com/jcmturner/aescts/v2
golang.org/x/net/http/httpguts
github.com/jcmturner/gokrb5/v8/crypto/common
github.com/jcmturner/gofork/x/crypto/pbkdf2
github.com/jcmturner/gokrb5/v8/crypto/rfc3961
golang.org/x/net/http2
google.golang.org/protobuf/internal/encoding/tag
google.golang.org/protobuf/encoding/protojson
github.com/jcmturner/gokrb5/v8/crypto/rfc3962
github.com/gogo/protobuf/gogoproto
golang.org/x/crypto/md4
golang.org/x/crypto/pbkdf2
github.com/jcmturner/gokrb5/v8/iana/chksumtype
github.com/jcmturner/gokrb5/v8/crypto/rfc8009
google.golang.org/protobuf/internal/impl
github.com/cockroachdb/cockroach/pkg/geo/geopb
github.com/cockroachdb/cockroach/pkg/kv/kvserver/concurrency/lock
github.com/cockroachdb/cockroach/pkg/util/log/logpb
github.com/jcmturner/gokrb5/v8/crypto/rfc4757
github.com/jcmturner/gokrb5/v8/iana/patype
github.com/jcmturner/gokrb5/v8/iana
github.com/jcmturner/gokrb5/v8/iana/addrtype
github.com/jcmturner/gokrb5/v8/iana/asnAppTag
github.com/jcmturner/gokrb5/v8/iana/errorcode
github.com/jcmturner/gokrb5/v8/iana/flags
github.com/jcmturner/gokrb5/v8/types
github.com/jcmturner/gokrb5/v8/iana/keyusage
github.com/jcmturner/gokrb5/v8/krberror
github.com/jcmturner/gokrb5/v8/iana/adtype
github.com/cockroachdb/cockroach/pkg/util/log/channel
github.com/cockroachdb/cockroach/pkg/util/log/severity
github.com/jcmturner/gokrb5/v8/iana/msgtype
github.com/jcmturner/rpc/v2/ndr
github.com/klauspost/compress/fse
github.com/jcmturner/gokrb5/v8/crypto
github.com/klauspost/compress/zstd/internal/xxhash
github.com/pierrec/lz4/internal/xxh32
github.com/pierrec/lz4
github.com/klauspost/compress/huff0
github.com/jcmturner/rpc/v2/mstypes
github.com/jcmturner/gokrb5/v8/keytab
github.com/jcmturner/gokrb5/v8/gssapi
github.com/cockroachdb/errors/errorspb
github.com/gogo/protobuf/jsonpb
github.com/cockroachdb/cockroach/pkg/util/tracing/tracingpb
github.com/jcmturner/gokrb5/v8/credentials
github.com/jcmturner/gokrb5/v8/pac
github.com/klauspost/compress/zstd
github.com/rcrowley/go-metrics
golang.org/x/net/internal/socks
github.com/jcmturner/gokrb5/v8/messages
github.com/apache/thrift/lib/go/thrift
github.com/cockroachdb/errors/errbase
golang.org/x/net/proxy
github.com/go-logfmt/logfmt
github.com/opentracing-contrib/go-observer
github.com/jcmturner/gokrb5/v8/kadmin
github.com/openzipkin-contrib/zipkin-go-opentracing/flag
github.com/openzipkin-contrib/zipkin-go-opentracing/types
github.com/openzipkin-contrib/zipkin-go-opentracing/wire
github.com/jcmturner/gokrb5/v8/client
github.com/petermattis/goid
github.com/cockroachdb/errors/markers
github.com/cockroachdb/errors/barriers
github.com/cockroachdb/errors/assert
github.com/cockroachdb/errors/contexttags
github.com/cockroachdb/errors/domains
github.com/cockroachdb/errors/secondary
github.com/cockroachdb/errors/withstack
github.com/cockroachdb/errors/hintdetail
github.com/cockroachdb/errors/issuelink
github.com/cockroachdb/errors/safedetails
github.com/cockroachdb/errors/telemetrykeys
github.com/pmezard/go-difflib/difflib
gopkg.in/DataDog/dd-trace-go.v1/ddtrace
github.com/cockroachdb/errors/errutil
github.com/cockroachdb/errors/report
google.golang.org/protobuf/internal/filetype
gopkg.in/DataDog/dd-trace-go.v1/ddtrace/ext
gopkg.in/DataDog/dd-trace-go.v1/ddtrace/internal
github.com/Shopify/sarama
github.com/DataDog/datadog-go/statsd
github.com/philhofer/fwd
golang.org/x/time/rate
golang.org/x/xerrors/internal
github.com/openzipkin-contrib/zipkin-go-opentracing/thrift/gen-go/scribe
google.golang.org/protobuf/runtime/protoimpl
github.com/cockroachdb/errors
github.com/openzipkin-contrib/zipkin-go-opentracing/thrift/gen-go/zipkincore
github.com/tinylib/msgp/msgp
google.golang.org/protobuf/types/descriptorpb
google.golang.org/protobuf/types/known/anypb
google.golang.org/protobuf/types/known/durationpb
github.com/cockroachdb/cockroach/pkg/util/version
github.com/cockroachdb/cockroach/pkg/util
github.com/cockroachdb/cockroach/pkg/util/sysutil
github.com/cockroachdb/cockroach/pkg/build
github.com/cockroachdb/cockroach/pkg/util/log/eventpb
github.com/cockroachdb/cockroach/pkg/util/log/logconfig
github.com/cockroachdb/cockroach/pkg/util/fileutil
github.com/cockroachdb/cockroach/pkg/util/timeutil
github.com/cockroachdb/cockroach/pkg/testutils/skip
github.com/cockroachdb/cockroach/pkg/settings
github.com/cockroachdb/cockroach/pkg/util/iterutil
github.com/cockroachdb/cockroach/pkg/util/uint128
google.golang.org/protobuf/reflect/protodesc
github.com/golang/protobuf/protoc-gen-go/descriptor
github.com/cockroachdb/cockroach/pkg/util/uuid
github.com/golang/protobuf/ptypes/any
github.com/golang/protobuf/ptypes/duration
google.golang.org/protobuf/types/known/timestamppb
github.com/golang/protobuf/ptypes/timestamp
google.golang.org/protobuf/types/known/wrapperspb
google.golang.org/genproto/googleapis/api/httpbody
github.com/golang/protobuf/proto
google.golang.org/protobuf/types/known/fieldmaskpb
google.golang.org/genproto/googleapis/rpc/status
google.golang.org/genproto/googleapis/api/annotations
github.com/golang/protobuf/ptypes/wrappers
golang.org/x/xerrors
google.golang.org/genproto/protobuf/field_mask
gopkg.in/DataDog/dd-trace-go.v1/internal
github.com/google/uuid
gopkg.in/DataDog/dd-trace-go.v1/internal/version
github.com/cockroachdb/errors/oserror
github.com/cockroachdb/ttycolor
gopkg.in/DataDog/dd-trace-go.v1/internal/log
gopkg.in/DataDog/dd-trace-go.v1/internal/globalconfig
github.com/cockroachdb/cockroach/pkg/sql/pgwire/pgcode
github.com/lib/pq/oid
gopkg.in/DataDog/dd-trace-go.v1/ddtrace/tracer
github.com/lib/pq/scram
github.com/cockroachdb/cockroach/pkg/util/arith
github.com/golang/protobuf/descriptor
github.com/golang/protobuf/jsonpb
github.com/grpc-ecosystem/grpc-gateway/internal
github.com/golang/protobuf/ptypes
google.golang.org/grpc/credentials
google.golang.org/grpc/encoding/proto
google.golang.org/grpc/internal/status
google.golang.org/grpc/binarylog/grpc_binarylog_v1
google.golang.org/grpc/resolver
google.golang.org/grpc/internal
google.golang.org/grpc/status
google.golang.org/grpc/internal/grpcutil
google.golang.org/grpc/balancer
google.golang.org/grpc/internal/channelz
google.golang.org/grpc/balancer/grpclb/state
google.golang.org/grpc/internal/binarylog
google.golang.org/grpc/balancer/base
google.golang.org/grpc/internal/serviceconfig
google.golang.org/grpc/internal/resolver/dns
github.com/grpc-ecosystem/grpc-gateway/runtime
google.golang.org/grpc/internal/resolver
google.golang.org/grpc/balancer/roundrobin
google.golang.org/grpc/internal/resolver/passthrough
github.com/cockroachdb/cockroach/pkg/docs
google.golang.org/grpc/internal/transport/networktype
google.golang.org/grpc/internal/metadata
google.golang.org/grpc/peer
github.com/openzipkin-contrib/zipkin-go-opentracing
gopkg.in/DataDog/dd-trace-go.v1/ddtrace/opentracer
google.golang.org/grpc/internal/resolver/unix
github.com/lib/pq
github.com/cockroachdb/cockroach/pkg/cli/cliflags
google.golang.org/grpc/internal/transport
github.com/biogo/store/llrb
github.com/gogo/googleapis/google/rpc
github.com/cockroachdb/cockroach/pkg/util/interval
github.com/golang/mock/gomock
go.etcd.io/etcd/raft/v3/raftpb
github.com/cockroachdb/cockroach/pkg/util/protoutil
github.com/VividCortex/ewma
github.com/codahale/hdrhistogram
github.com/beorn7/perks/quantile
github.com/cespare/xxhash/v2
github.com/prometheus/client_model/go
github.com/matttproud/golang_protobuf_extensions/pbutil
github.com/prometheus/common/internal/bitbucket.org/ww/goautoneg
github.com/prometheus/common/model
github.com/prometheus/procfs/internal/fs
github.com/gogo/status
github.com/cockroachdb/cockroach/pkg/sql/pgwire/pgerror
github.com/prometheus/procfs/internal/util
github.com/cockroachdb/cockroach/pkg/util/stringencoding
github.com/prometheus/client_golang/prometheus/internal
google.golang.org/grpc
github.com/cockroachdb/cockroach/pkg/util/leaktest
github.com/cockroachdb/cockroach/pkg/sql/lexbase
github.com/cockroachdb/errors/extgrpc
github.com/prometheus/procfs
golang.org/x/crypto/blowfish
# github.com/cockroachdb/cockroach/pkg/sql/lexbase
pkg/sql/lexbase/predicates.go:45:17: undefined: reservedKeywords
golang.org/x/crypto/ocsp
golang.org/x/sync/errgroup
github.com/prometheus/common/expfmt
github.com/cockroachdb/cockroach/pkg/util/netutil/addr
golang.org/x/crypto/bcrypt
github.com/cockroachdb/cockroach/pkg/util/bitarray
github.com/cockroachdb/cockroach/pkg/util/duration
github.com/cockroachdb/cockroach/pkg/util/ipaddr
github.com/cockroachdb/cockroach/pkg/util/errorutil/unimplemented
github.com/cockroachdb/pebble/internal/invariants
github.com/cockroachdb/pebble/internal/fastrand
github.com/cockroachdb/pebble/vfs
golang.org/x/exp/rand
github.com/cockroachdb/cockroach/pkg/util/timeutil/pgdate
github.com/cockroachdb/pebble/internal/rawalloc
github.com/cockroachdb/cockroach/pkg/util/timeofday
github.com/cockroachdb/pebble/internal/bytealloc
github.com/cockroachdb/pebble/internal/manual
github.com/cockroachdb/pebble/internal/humanize
github.com/cockroachdb/pebble/internal/rate
github.com/cockroachdb/pebble/internal/crc
github.com/DataDog/zstd
github.com/cockroachdb/pebble/internal/intern
github.com/golang/geo/s1
github.com/cockroachdb/pebble/internal/base
github.com/cockroachdb/pebble/vfs/atomicfs
github.com/golang/geo/r1
github.com/cockroachdb/cockroach/pkg/util/timetz
github.com/golang/geo/r3
github.com/golang/geo/r2
github.com/prometheus/client_golang/prometheus
github.com/cockroachdb/cockroach/pkg/util/encoding
github.com/cockroachdb/pebble/internal/arenaskl
github.com/grpc-ecosystem/grpc-opentracing/go/otgrpc
github.com/lightstep/lightstep-tracer-common/golang/gogo/collectorpb
github.com/cockroachdb/pebble/internal/batchskl
github.com/cockroachdb/pebble/internal/manifest
github.com/cockroachdb/pebble/internal/rangedel
github.com/cockroachdb/pebble/record
github.com/golang/geo/s2
github.com/twpayne/go-geom
github.com/pierrre/geohash
github.com/lightstep/lightstep-tracer-common/golang/gogo/metricspb
github.com/twpayne/go-kml
github.com/lightstep/lightstep-tracer-go/internal/metrics
github.com/prometheus/client_golang/prometheus/graphite
github.com/cockroachdb/pebble/internal/private
github.com/lightstep/lightstep-tracer-go
github.com/cockroachdb/cockroach/pkg/geo/geos
github.com/twpayne/go-geom/xy/orientation
github.com/twpayne/go-geom/xy/internal/robustdeterminate
github.com/twpayne/go-geom/xy/location
github.com/cockroachdb/cockroach/pkg/geo/wkt
github.com/twpayne/go-geom/encoding/wkbcommon
github.com/twpayne/go-geom/encoding/geojson
github.com/twpayne/go-geom/encoding/ewkb
github.com/twpayne/go-geom/encoding/kml
github.com/cockroachdb/pebble/internal/cache
github.com/twpayne/go-geom/encoding/wkb
github.com/twpayne/go-geom/encoding/wkt
github.com/twpayne/go-geom/encoding/ewkbhex
github.com/twpayne/go-geom/bigxy
github.com/twpayne/go-geom/sorting
github.com/twpayne/go-geom/transform
github.com/twpayne/go-geom/xy/internal
github.com/twpayne/go-geom/xy/internal/raycrossing
github.com/twpayne/go-geom/xy/internal/hcoords
github.com/twpayne/go-geom/xy/lineintersection
github.com/cockroachdb/cockroach/pkg/util/tracing
github.com/twpayne/go-geom/xy/internal/centralendpoint
github.com/cockroachdb/cockroach/pkg/kv/kvbase
github.com/twpayne/go-geom/encoding/wkbhex
gopkg.in/yaml.v3
golang.org/x/text/internal/tag
github.com/twpayne/go-geom/xy/lineintersector
github.com/cockroachdb/cockroach/pkg/sql/pgwire/pgnotice
golang.org/x/text/internal/language
github.com/cockroachdb/cockroach/pkg/sql/privilege
github.com/twpayne/go-geom/xy
github.com/cockroachdb/cockroach/pkg/sql/oidext
github.com/cockroachdb/cockroach/pkg/util/treeprinter
github.com/cockroachdb/cockroach/pkg/geo/geographiclib
github.com/cockroachdb/cockroach/pkg/geo/geodist
github.com/cockroachdb/cockroach/pkg/util/unique
github.com/cockroachdb/cockroach/pkg/util/pretty
github.com/google/go-cmp/cmp/internal/flags
github.com/cockroachdb/cockroach/pkg/util/log
github.com/google/go-cmp/cmp/internal/diff
golang.org/x/text/internal/language/compact
github.com/google/go-cmp/cmp/internal/function
github.com/google/go-cmp/cmp/internal/value
github.com/containerd/containerd/errdefs
golang.org/x/text/language
github.com/sirupsen/logrus
github.com/google/go-cmp/cmp
github.com/stretchr/testify/assert
golang.org/x/text/internal/colltab
github.com/containerd/containerd/log
github.com/opencontainers/go-digest
golang.org/x/text/collate
github.com/opencontainers/image-spec/specs-go
github.com/stretchr/testify/require
github.com/docker/docker/api/types/blkiodev
github.com/opencontainers/image-spec/specs-go/v1
github.com/docker/distribution/digestset
github.com/containerd/containerd/platforms
github.com/docker/distribution/reference
github.com/cockroachdb/cockroach/pkg/util/hlc
github.com/cockroachdb/cockroach/pkg/util/metric
github.com/cockroachdb/cockroach/pkg/util/contextutil
github.com/cockroachdb/cockroach/pkg/util/quotapool
github.com/cockroachdb/cockroach/pkg/util/log/logcrash
github.com/cockroachdb/cockroach/pkg/util/errorutil
github.com/cockroachdb/cockroach/pkg/util/retry
github.com/cockroachdb/cockroach/pkg/util/cache
github.com/docker/docker/api/types/mount
github.com/docker/docker/api/types/strslice
github.com/docker/go-connections/nat
github.com/docker/go-units
github.com/cockroachdb/cockroach/pkg/server/telemetry
github.com/docker/docker/api/types/versions
github.com/docker/docker/api/types/container
github.com/docker/docker/api/types/filters
github.com/cockroachdb/cockroach/pkg/sql/sqltelemetry
github.com/docker/docker/api/types/network
github.com/docker/docker/api/types/registry
github.com/cockroachdb/cockroach/pkg/sql/roleoption
github.com/docker/docker/api/types/swarm/runtime
github.com/docker/docker/api/types/events
github.com/docker/docker/api
github.com/docker/docker/api/types/image
github.com/docker/docker/api/types/time
github.com/docker/distribution/registry/api/errcode
github.com/docker/docker/api/types/swarm
github.com/docker/go-connections/sockets
github.com/docker/docker/api/types
github.com/docker/docker/errdefs
github.com/docker/go-connections/tlsconfig
github.com/moby/term
github.com/morikuni/aec
github.com/docker/docker/api/types/volume
github.com/docker/docker/pkg/stdcopy
github.com/docker/docker/client
github.com/mattn/go-isatty
github.com/docker/docker/pkg/jsonmessage
github.com/cockroachdb/cockroach/pkg/storage/enginepb
github.com/cockroachdb/cockroach/pkg/kv/kvserver/readsummary/rspb
github.com/cockroachdb/cockroach/pkg/geo/geoprojbase
github.com/cockroachdb/cockroach/pkg/roachpb
github.com/cockroachdb/cockroach/pkg/util/stop
github.com/cockroachdb/cockroach/pkg/sql/inverted
github.com/cockroachdb/cockroach/pkg/clusterversion
github.com/cockroachdb/cockroach/pkg/keys
github.com/cockroachdb/cockroach/pkg/settings/cluster
github.com/cockroachdb/cockroach/pkg/util/mon
github.com/cockroachdb/cockroach/pkg/sql/catalog/catconstants
github.com/cockroachdb/cockroach/pkg/geo
github.com/cockroachdb/cockroach/pkg/geo/geosegmentize
github.com/cockroachdb/cockroach/pkg/util/json
github.com/cockroachdb/cockroach/pkg/geo/geogfn
github.com/cockroachdb/cockroach/pkg/geo/geomfn
github.com/cockroachdb/cockroach/pkg/geo/geoindex
github.com/cockroachdb/pebble/sstable
github.com/cockroachdb/pebble
builder for '/nix/store/6b7j06423fzjbrqcssc6638f6iy5h5l1-cockroach-21.2.4.drv' failed with exit code 1
error: build of '/nix/store/6b7j06423fzjbrqcssc6638f6iy5h5l1-cockroach-21.2.4.drv' failed

I really don't know why it failed here.

I'm really not familiar enough with golang here to know where to go from here. Even the default `buildPhase`, I'm not familiar with what any of the `go *` commands actually do.
