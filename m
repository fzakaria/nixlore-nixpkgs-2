From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: add output `wheel`
Date: Wed, 19 May 2021 09:27:13 +0000
Message-ID: <122573.r662965102@nixpkgs.nixlore.dev>
In-Reply-To: <122573@nixpkgs.nixlore.dev>
References: <122573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122573#pullrequestreview-662965102
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you prefix everything with `python`, as is done for example with the `pythonNamespacesHook`. All hooks unrelated to a subpackage are prefixed with it.
