From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] opentsdb: 2.4.0 -> 2.4.1
Date: Fri, 03 Feb 2023 03:41:47 +0000
Message-ID: <213485.c1414819387@nixpkgs.nixlore.dev>
In-Reply-To: <213485@nixpkgs.nixlore.dev>
References: <213485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213485#issuecomment-1414819387
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure why it was needed for this PR

Because in the `preBuild` step where I'm doing `ln -s` I rely on the filename being exactly the same as on Maven.
