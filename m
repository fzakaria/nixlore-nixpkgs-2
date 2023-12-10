From: "ShamrockLee" <ShamrockLee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] trivial-builders: replace writeReferencesToFile with writeClosure
Date: Sun, 10 Dec 2023 16:01:54 +0000
Message-ID: <178717.c1849004395@nixpkgs.nixlore.dev>
In-Reply-To: <178717@nixpkgs.nixlore.dev>
References: <178717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178717#issuecomment-1849004395
X-GitHub-Login: ShamrockLee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Now that #204462 is merged, I refined the all-references part of tests.trivial-builders.references.\n\nI also added two package tests tests.trivial-builders.writeMultipleReferencesToFile-single and tests.trivial-builders.writeMultipleReferencesToFile-mixed that doesn't require Linux VM instances to run. They compare the result of writeMultipleReferencesToFile with that of writeReferencesToFile. They are inspired by tests.trivial-builders-writeStringReferencesToFile.

@roberth @SomeoneSerge could you help take a look at the tests?
