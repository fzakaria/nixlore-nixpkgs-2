From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/23] Switch to PyPA build, installer, and flit-core to build Python packages
Date: Tue, 01 Aug 2023 11:33:19 +0000
Message-ID: <245509.c1660132133@nixpkgs.nixlore.dev>
In-Reply-To: <245509@nixpkgs.nixlore.dev>
References: <245509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245509#issuecomment-1660132133
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your suggestions.

> Do we really need to explicitly add wheel everywhere? Maybe setuptools and friends should just propagate it.

I can see this perspective – it's good enough for all or nearly all cases, less work, and less breakage. My personal preference is to follow [PEP 517](https://peps.python.org/pep-0517/) exactly or choose the option that defines the dependency explicitly for clarity. To address the extra work and breakage issue, I'm willing to spend time perusing Hydra runs and bug reports to fix everything. I welcome counterpoints to this line of thought too.

> Also, if we do end up doing this, please squash the wheel-adding into one commit - the history is now absolutely impossible to browse on the web.

I will do this right now, didn't know about this GitHub limitation.
