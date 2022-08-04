From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: arrow-cpp build failure
Date: Thu, 04 Aug 2022 12:52:10 +0000
Message-ID: <185082.c1205215291@nixpkgs.nixlore.dev>
In-Reply-To: <185082@nixpkgs.nixlore.dev>
References: <185082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185082#issuecomment-1205215291
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please include meaningful information when creating issues like relevant log parts. Just linking a failed hydra build is not enough.

----
```
Running arrow-flight-test, redirecting output into /build/apache-arrow-8.0.0/cpp/build/build/test-logs/arrow-flight-test.txt (attempt 1/1)
Traceback (most recent call last):
  File "/build/apache-arrow-8.0.0/cpp/build-support/asan_symbolize.py", line 368, in <module>
Running main() from /build/source/googletest/src/gtest_main.cc
Note: Google Test filter = -S3OptionsTest.FromUri:S3RegionResolutionTest.NonExistentBucket:S3RegionResolutionTest.PublicBucket:S3RegionResolutionTest.RestrictedBucket:TestMinioServer.Connect:TestS3FS.*:TestS3FSGeneric.*
```
```
[----------] 7 tests from GrpcDoPutTest
[ RUN      ] GrpcDoPutTest.TestInts
/build/apache-arrow-8.0.0/cpp/src/arrow/flight/test_definitions.cc:690: Failure
Failed
    loop.process_stdin()
  File "/build/apache-arrow-8.0.0/cpp/build-support/asan_symbolize.py", line 348, in process_stdin
    print(self.current_line)
UnicodeEncodeError: 'utf-8' codec can't encode characters in position 83-89: surrogates not allowed
/build/apache-arrow-8.0.0/cpp/build/src/arrow/flight
```
