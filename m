From: "mmahut" <mmahut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] maintainers: prefix number with underscore
Date: Sun, 16 Aug 2020 10:00:59 +0000
Message-ID: <95553.c674506658@nixpkgs.nixlore.dev>
In-Reply-To: <95553@nixpkgs.nixlore.dev>
References: <95553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95553#issuecomment-674506658
X-GitHub-Login: mmahut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, not this again, I feel like I spend hours on discussing this trivial case. I don't think
this is a solution, unless it is agreed as a standard (which is in packages names, because there is a real
technical reason for this, not that someone is not paying and testing their changes introducing introduces a bug).

But if feel like this is a trip wire, let's create a meta data check in ofborg, that will be beneficial in the future as well.
