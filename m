From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: 24.0.4 -> 24.0.5
Date: Sat, 31 Jul 2021 06:50:31 +0000
Message-ID: <132163.c890301677@nixpkgs.nixlore.dev>
In-Reply-To: <132163@nixpkgs.nixlore.dev>
References: <132163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132163#issuecomment-890301677
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dlesl I've got a failure on erlang-ls on darwin
```
%%% els_workspace_symbol_SUITE ==> query_none: SKIPPED
%%% els_workspace_symbol_SUITE ==> {tc_auto_skip,
    {failed,
        {els_workspace_symbol_SUITE,init_per_testcase,
            {{already_started,<0.10303.0>},
             [{meck_proc,start,
                  [els_distribution_server,[no_link,passthrough]],
                  [{file,
                       "/private/tmp/nix-build-meck-0.9.0.drv-0/hex-source-meck-0.9.0/src/meck_proc.erl"},
                   {line,93}]},
              {els_test_utils,init_per_testcase,2,
                  [{file,
                       "/private/tmp/nix-build-erlang-ls-0.17.0.drv-0/source/apps/els_lsp/test/els_test_ut
                   {line,58}]},
              {test_server,do_init_per_testcase,2,
                  [{file,"test_server.erl"},{line,1553}]},
              {test_server,run_test_case_eval1,6,
                  [{file,"test_server.erl"},{line,1254}]},
              {test_server,run_test_case_eval,9,
                  [{file,"test_server.erl"},{line,1224}]}]}}}}

%%% erlang_ls_SUITE: ..
Skipped 146 (0, 146) tests. Passed 92 tests.
Results written to "/private/tmp/nix-build-erlang-ls-0.17.0.drv-0/source/_build/test/logs/index.html".
===> Failures occurred running tests: 146
```
I assume it's not a major problem and I'm going to proceed forward with merging once I've finished testing the other packages.
