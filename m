From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix conan build failure caused by failing pyjwt testcase
Date: Wed, 12 May 2021 17:33:22 +0000
Message-ID: <122743.c839963718@nixpkgs.nixlore.dev>
In-Reply-To: <122743@nixpkgs.nixlore.dev>
References: <122743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122743#issuecomment-839963718
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

some more context:

cc @bjornfor because he did the downgrade to 1.7.1

Shortly afterwards the pyjwt was upgraded from 2.0.1 to 2.1.0, where a previously suprressed test now passes and the suppression was [removed](https://github.com/NixOS/nixpkgs/pull/121891/files#diff-53e43da1647394ab9f4927045761c5a3e7d61d916188ebae708f117ace2cef6eL18-R32).
There were attempts to suppress this test conditionally depending on the version, which didn't work: #122380
