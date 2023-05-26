From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] oxidized: 0.26.3 -> 0.29.1
Date: Fri, 26 May 2023 07:21:34 +0000
Message-ID: <234001.c1563923971@nixpkgs.nixlore.dev>
In-Reply-To: <234001@nixpkgs.nixlore.dev>
References: <234001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234001#issuecomment-1563923971
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some notes:

- as it is this is a breaking change and can not be backported

- it would be possible to create a `buildEnv` to continue providing all binaries under the `oxidized` attribute
