From: "anthonyroussel" <anthonyroussel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ssm-agent: 3.0.755.0 -> 3.2.1297.0
Date: Wed, 23 Aug 2023 19:46:43 +0000
Message-ID: <248716.c1690542374@nixpkgs.nixlore.dev>
In-Reply-To: <248716@nixpkgs.nixlore.dev>
References: <248716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248716#issuecomment-1690542374
X-GitHub-Login: anthonyroussel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Do you a have a systematic reproduction of the issue?
> 
> The test might be flaky because looking at it I do not see a specific NixOS reason for it to fail. https://github.com/aws/amazon-ssm-agent/blob/4d3aa765c9d9aa13327a0b27641e64f0f690317a/agent/session/datachannel/datachannel_test.go#L239-L267

@LeSuisse Hello

Sorry for the late reply.

Yes indeed, looks like it is flaky test, because the test does pass today on my laptop.
