From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_aws-sdk-cpp:_1.9.150_=E2=86=92_1.9.238?=
Date: Tue, 19 Apr 2022 06:01:18 +0000
Message-ID: <169281.rc852623427@nixpkgs.nixlore.dev>
In-Reply-To: <169281@nixpkgs.nixlore.dev>
References: <169281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/169281#discussion_r852623427
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/aws-sdk-cpp/gcc11.patch b/pkgs/development/libraries/aws-sdk-cpp/gcc11.patch
> @@ -0,0 +1,171 @@
> [...]
> + #include <aws/core/client/ClientConfiguration.h>
> +@@ -257,4 +259,4 @@ TEST_F(CloudfrontOperationTest, TestCreateAndDeleteDistribution)
> +
> +     auto deleteDistributionOutcome = cloudFrontClient->DeleteDistribution2015_04_17(deleteDistributionRequest);
> +     ASSERT_TRUE(deleteDistributionOutcome.IsSuccess());
> +-}
> +\ No newline at end of file
> ++}

Added by editor, should remove as unecessary
