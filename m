From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] allow setuid and setgid wrappers to run in user namespaces
Date: Mon, 21 Aug 2023 15:02:59 +0000
Message-ID: <231673.c1686502171@nixpkgs.nixlore.dev>
In-Reply-To: <231673@nixpkgs.nixlore.dev>
References: <231673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231673#issuecomment-1686502171
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with Atemu. In my opinion, this is not the kind of low-risk, definitely-non-breaking bug-fixes that I expect to be backported to stable releases. This looks more like an improvement than a bug fix to me.
