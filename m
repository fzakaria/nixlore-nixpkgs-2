From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OpenSSL 3 planned critical bugfix coming Tuesday (2022-11-01)
Date: Tue, 01 Nov 2022 16:08:21 +0000
Message-ID: <198505.c1298766324@nixpkgs.nixlore.dev>
In-Reply-To: <198505@nixpkgs.nixlore.dev>
References: <198505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/198505#issuecomment-1298766324
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Vulnerability summary: https://github.com/NixOS/nixpkgs/pull/198999#issue-1431640194

Security advisory: https://www.openssl.org/news/secadv/20221101.txt
It downgrades the severity from "Critical" to "High" (rationale in [OpenSSL blog](https://www.openssl.org/blog/blog/2022/11/01/email-address-overflows/)).

Linking relevant PRs for the fix:

* `staging-next`: #198999
* `release-22.05`: #199001
