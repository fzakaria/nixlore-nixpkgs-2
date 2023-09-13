From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] aws-sam-cli: 1.90.0 -> 1.103.0
Date: Wed, 13 Sep 2023 16:31:55 +0000
Message-ID: <249774.c1717958552@nixpkgs.nixlore.dev>
In-Reply-To: <249774@nixpkgs.nixlore.dev>
References: <249774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249774#issuecomment-1717958552
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Waiting for #253315 to continue

Since v1.90, aws-sam-cli requires the following dependencies:

* boto3-stubs-apigateway
* boto3-stubs-cloudformation
* boto3-stubs-ecr
* boto3-stubs-iam
* boto3-stubs-lambda
* boto3-stubs-s3
* boto3-stubs-schemas
* boto3-stubs-secretsmanager
* boto3-stubs-signer
* boto3-stubs-stepfunctions
* boto3-stubs-sts
* boto3-stubs-xray

See https://github.com/aws/aws-sam-cli/blob/develop/requirements/base.txt#L35
