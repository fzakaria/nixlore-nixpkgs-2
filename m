From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix subversionClient hang on https connect
Date: Wed, 28 Sep 2022 09:36:12 +0000
Message-ID: <192998.c1260646973@nixpkgs.nixlore.dev>
In-Reply-To: <192998@nixpkgs.nixlore.dev>
References: <192998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192998#issuecomment-1260646973
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure this is necessary? Since `subversion` already has `{ openssl = openssl_1_1; }`, I think this is a noop.
