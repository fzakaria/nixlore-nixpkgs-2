From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] duckdb: run unit tests
Date: Sun, 01 May 2022 22:57:01 +0000
Message-ID: <171142.c1114356842@nixpkgs.nixlore.dev>
In-Reply-To: <171142@nixpkgs.nixlore.dev>
References: <171142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171142#issuecomment-1114356842
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interestingly, darwin-aarch64 gives me

```
Filters: exclude:*test_slow exclude:Test file buffers for reading/writing to file exclude:[test_slow] exclude:test/common/test_cast_hugeint.test exclude:test/sql/copy/csv/test_csv_remote.test exclude:test/sql/copy/parquet/test_parquet_remote.test test/sql/aggregate/aggregates/test_kurtosis.test test/sql/aggregate/aggregates/test_skewness.test test/sql/function/list/aggregates/skewness.test
No test cases matched 'exclude:*test_slowexclude:Test file buffers for reading/writing to fileexclude:[test_slow]exclude:test/common/test_cast_hugeint.testexclude:test/sql/copy/csv/test_csv_remote.testexclude:test/sql/copy/parquet/test_parquet_remote.testtest/sql/aggregate/aggregates/test_kurtosis.testtest/sql/aggregate/aggregates/test_skewness.testtest/sql/function/list/aggregates/skewness.test'
===============================================================================
No tests ran
```
