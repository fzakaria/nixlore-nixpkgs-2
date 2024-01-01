From: "jonathanlking" <jonathanlking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: p11-kit fails to build locally on non-NixOS systems (single-user install) due to failing tests on master
Date: Mon, 01 Jan 2024 16:57:46 +0000
Message-ID: <96715.c1873399958@nixpkgs.nixlore.dev>
In-Reply-To: <96715@nixpkgs.nixlore.dev>
References: <96715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96715#issuecomment-1873399958
X-GitHub-Login: jonathanlking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jtojnar good spot, thanks!
Yes, adding back the `preCheck` step that sets `FAKED_MODE` makes things build again 🎉
I intend to open a PR with that change now.
