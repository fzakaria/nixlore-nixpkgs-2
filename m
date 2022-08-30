From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Batch update aws packages
Date: Tue, 30 Aug 2022 14:59:33 +0000
Message-ID: <180422.c1231789092@nixpkgs.nixlore.dev>
In-Reply-To: <180422@nixpkgs.nixlore.dev>
References: <180422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180422#issuecomment-1231789092
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the latest version just a test fails:

```
aws-sdk-cpp> /build/source/aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp:190: Failure
aws-sdk-cpp> The difference between step.newTokenBucketRate and retryTokenBucket.T_GetFillRate() is 0.0017265603999998547, which exceeds EPSILON, where
aws-sdk-cpp> step.newTokenBucketRate evaluates to 0.69120000000000004,
aws-sdk-cpp> retryTokenBucket.T_GetFillRate() evaluates to 0.68947343960000018, and
aws-sdk-cpp> EPSILON evaluates to 9.9999999999999995e-07.
aws-sdk-cpp> /build/source/aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp:190: Failure
aws-sdk-cpp> The difference between step.newTokenBucketRate and retryTokenBucket.T_GetFillRate() is 0.0023503203999999389, which exceeds EPSILON, where
aws-sdk-cpp> step.newTokenBucketRate evaluates to 1.0975999999999999,
aws-sdk-cpp> retryTokenBucket.T_GetFillRate() evaluates to 1.0952496796, and
aws-sdk-cpp> EPSILON evaluates to 9.9999999999999995e-07.
aws-sdk-cpp> /build/source/aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp:190: Failure
aws-sdk-cpp> The difference between step.newTokenBucketRate and retryTokenBucket.T_GetFillRate() is 0.0014017472944809484, which exceeds EPSILON, where
aws-sdk-cpp> step.newTokenBucketRate evaluates to 3.8218740000000002,
aws-sdk-cpp> retryTokenBucket.T_GetFillRate() evaluates to 3.8204722527055193, and
aws-sdk-cpp> EPSILON evaluates to 9.9999999999999995e-07.
aws-sdk-cpp> /build/source/aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp:190: Failure
aws-sdk-cpp> The difference between step.newTokenBucketRate and retryTokenBucket.T_GetFillRate() is 0.00055633554627831927, which exceeds EPSILON, where
aws-sdk-cpp> step.newTokenBucketRate evaluates to 4.2003729999999999,
aws-sdk-cpp> retryTokenBucket.T_GetFillRate() evaluates to 4.1998166644537216, and
aws-sdk-cpp> EPSILON evaluates to 9.9999999999999995e-07.
aws-sdk-cpp> /build/source/aws-cpp-sdk-core-tests/aws/client/AdaptiveRetryStrategyTest.cpp:190: Failure
aws-sdk-cpp> The difference between step.newTokenBucketRate and retryTokenBucket.T_GetFillRate() is 0.0019530492986188364, which exceeds EPSILON, where
aws-sdk-cpp> step.newTokenBucketRate evaluates to 3.452226,
aws-sdk-cpp> retryTokenBucket.T_GetFillRate() evaluates to 3.4502729507013812, and
aws-sdk-cpp> EPSILON evaluates to 9.9999999999999995e-07.
```
