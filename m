From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310: fix build on darwin
Date: Wed, 21 Apr 2021 08:51:18 +0000
Message-ID: <119921.c823896286@nixpkgs.nixlore.dev>
In-Reply-To: <119921@nixpkgs.nixlore.dev>
References: <119921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119921#issuecomment-823896286
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! Maybe it’d be more future‐proof to use `pythonAtLeast "3.7"`, unless there’s any realistic expectation of these patches becoming unnecessary in a near‐future release?
